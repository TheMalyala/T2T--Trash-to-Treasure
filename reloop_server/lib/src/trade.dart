import 'dart:convert';
import 'package:serverpod/serverpod.dart';
import 'api.dart';
import 'market.dart';
import 'plans.dart';
import 'quality.dart';
import 'policy.dart';

Future<void> record(
  Query q,
  String category,
  String reference,
  String actor,
  int revision,
  Json data,
) async {
  await q(
    '''INSERT INTO t2t_commercial(category,reference,actor,revision,payload,"createdAt")
 VALUES(@cat,@ref,@actor,@rev,@payload,now())''',
    {
      'cat': category,
      'ref': reference,
      'actor': actor,
      'rev': revision,
      'payload': jsonEncode(data),
    },
  );
}

Future<Json> negotiate(Query q, Json body, Json who) async {
  final org = who['organisation'], code = body['code'];
  if (code is! String || body['revision'] is! int) throw Refusal(422, 'input');
  final plans = await q(
    'SELECT terms,revision,state,expires<=now(),owner FROM t2t_plan WHERE code=@code FOR UPDATE',
    {'code': code},
  );
  if (plans.isEmpty) throw Refusal(404, 'unavailable');
  final p = plans.single;
  final Json terms = jsonDecode(p[0]);
  if (!(terms['parties'] as List).contains(org))
    throw Refusal(404, 'unavailable');
  if (p[1] != body['revision'] || p[2] != 'Draft' || p[3] == true)
    throw Refusal(409, 'stale');
  int rev = p[1];
  if (body['action'] == 'counter') {
    final price = body['price'];
    if (price is! int ||
        price < 0 ||
        price > 100000 ||
        price == terms['paisePerKg'] ||
        terms['window'] != null)
      throw Refusal(422, 'invalid_terms');
    rev++;
    terms['previousPrice'] = terms['paisePerKg'];
    terms['paisePerKg'] = price;
    terms['approvalRequired'] = true;
    terms['approvals'] = [];
    await record(q, 'quote', code, org, rev, terms);
    await q(
      'UPDATE t2t_plan SET revision=@rev,terms=@terms WHERE code=@code',
      {'code': code, 'terms': jsonEncode(terms), 'rev': rev},
    );
  } else {
    if (terms['approvalRequired'] != true) throw Refusal(409, 'fixed');
    final approvals = terms['approvals'] as List;
    if (approvals.contains(org)) throw Refusal(409, 'already_approved');
    await record(q, 'approval', code, org, rev, {'approved': true});
    approvals.add(org);
    await q('UPDATE t2t_plan SET terms=@terms WHERE code=@code', {
      'code': code,
      'terms': jsonEncode(terms),
    });
  }
  return {
    'resource_id': code,
    'revision': rev,
    'status': body['action'] == 'approve' ? 'Approved' : 'Countered',
    'next_action': 'review_plan',
  };
}

int compareBids(Json a, Json b) {
  for (final key in ['yieldCost', 'landed', 'risk']) {
    final d = (a[key] as int).compareTo(b[key]);
    if (d != 0) return d;
  }
  return (a['lot'] as String).compareTo(b['lot']);
}

List<Json> rank(List<Json> bids) {
  bids.sort(compareBids);
  for (final b in bids) {
    final winner = bids.first;
    b['reason'] = identical(b, winner)
        ? 'WINNER'
        : b['yieldCost'] != winner['yieldCost']
        ? 'YIELD_COST'
        : b['landed'] != winner['landed']
        ? 'LANDED_COST'
        : b['risk'] != winner['risk']
        ? 'RELIABILITY'
        : 'STABLE_ID';
  }
  return bids;
}

Future<Response> tradeView(Session s, Json who) async {
  final org = who['organisation'];
  final plans = await s.db.unsafeQuery(
    """SELECT code,state,revision,demand FROM t2t_plan
 WHERE owner=@org OR (terms::jsonb -> 'parties') @> jsonb_build_array(@org::text) ORDER BY id DESC LIMIT 40""",
    parameters: QueryParameters.named({'org': org}),
  );
  final windows = await s.db.unsafeQuery(
    '''SELECT w.code,w.reserve,w.minimum,w.grade,w.closes,w.closes<=now(),w.owner=l.owner AND w.owner=@org,l.form,w.revision,w.owner,
 (SELECT count(*) FROM t2t_commercial WHERE category='bid' AND reference=w.code AND actor=@org)
 FROM t2t_window w JOIN t2t_listing l ON l.code=w.demand ORDER BY w.id DESC LIMIT 30''',
    parameters: QueryParameters.named({'org': org}),
  );
  final items = <Json>[];
  for (final window in windows) {
    final bids = await s.db.unsafeQuery(
      """SELECT DISTINCT ON(actor) actor,payload FROM t2t_commercial
 WHERE category='bid' AND reference=@ref AND (actor=@org OR @owner::boolean) ORDER BY actor,revision DESC""",
      parameters: QueryParameters.named({
        'ref': window[0],
        'org': org,
        'owner': window[6] && window[5],
      }),
    );
    final views = bids.map<Json>((b) => jsonDecode(b[1])).toList();
    if (window[5] && window[6]) rank(views);
    items.add({
      'code': window[0],
      'reserve': window[1],
      'minimum': window[2],
      'grade': window[3],
      'closes': (window[4] as DateTime).toUtc().toIso8601String(),
      'closed': window[5],
      'owner': window[6],
      'form': window[7],
      'revision': window[8],
      'bidRevision': window[10],
      'bids': views,
    });
  }
  return reply(200, {
    'windows': items,
    'plans': plans
        .map(
          (r) => {
            'code': r[0],
            'state': r[1],
            'revision': r[2],
            'demand': r[3],
          },
        )
        .toList(),
  });
}

Future<Json> commercial(Query q, Json body, Json who) async {
  final org = who['organisation'],
      code = body['code'],
      action = body['action'],
      price = body['price'];
  if (code is! String || body['revision'] is! int) throw Refusal(422, 'input');
  if (action != 'award' && (price is! int || price < 1 || price > 100000))
    throw Refusal(422, 'price');
  if (action == 'open') {
    final seconds = body['seconds'];
    if (seconds is! int || seconds < 5 || seconds > 86400)
      throw Refusal(422, 'duration');
    final d = await q(
      """SELECT grams-held-committed,grade,revision FROM t2t_listing WHERE code=@code AND owner=@org AND direction='request' AND state='Eligible' AND area='Madhapur' FOR UPDATE""",
      {'code': code, 'org': org},
    );
    if (d.isEmpty) throw Refusal(404, 'unavailable');
    if (d.single[2] != body['revision'] || d.single[0] <= 0)
      throw Refusal(409, 'stale');
    final id = uuid.v4();
    await q(
      """INSERT INTO t2t_window(code,owner,demand,reserve,minimum,grade,opens,closes,revision)
 VALUES(@id,@org,@code,@price,@minimum,@grade,now(),now()+make_interval(secs=>@seconds::int),1)""",
      {
        'id': id,
        'org': org,
        'code': code,
        'price': price,
        'minimum': d.single[0],
        'grade': d.single[1],
        'seconds': seconds,
      },
    );
    return {
      'resource_id': id,
      'revision': 1,
      'status': 'Open',
      'next_action': 'trade',
    };
  }
  final w = await q(
    '''SELECT w.owner,w.demand,w.reserve,w.minimum,w.grade,w.closes<=clock_timestamp(),l.form,l.revision,w.revision
 FROM t2t_window w JOIN t2t_listing l ON l.code=w.demand WHERE w.code=@code FOR UPDATE OF w''',
    {'code': code},
  );
  if (w.isEmpty) throw Refusal(404, 'unavailable');
  final row = w.single;
  if (action == 'bid') {
    if (row[0] == org) throw Refusal(404, 'unavailable');
    if (row[5] || price > row[2]) throw Refusal(409, 'closed_or_above_ceiling');
    final lot = body['lot'];
    if (lot is! String) throw Refusal(422, 'lot');
    final valid = await q(
      """SELECT area,revision FROM t2t_listing WHERE code=@lot AND owner=@org AND direction='offer' AND state='Eligible' AND grams-held-committed>=@minimum AND form=@form AND grade=@grade AND "validUntil">@clock""",
      {
        'lot': lot,
        'org': org,
        'minimum': row[3],
        'form': row[6],
        'grade': row[4],
        'clock': DateTime.parse(seedClock),
      },
    );
    if (valid.isEmpty) throw Refusal(404, 'unavailable');
    final metres = roadMetres[areas.indexOf(valid.single[0])];
    if (metres > 10000) throw Refusal(422, 'RADIUS_EXCEEDED');
    final history = await q(
      "SELECT count(*) FROM t2t_commercial WHERE category='bid' AND reference=@code AND actor=@org",
      {'code': code, 'org': org},
    );
    final int revision = history.single[0];
    if (revision != body['revision']) throw Refusal(409, 'stale');
    final yieldBp = {'A': 9500, 'B': 8500, 'C': 7000}[row[4]]!;
    final freight = metres * 2;
    final amount = ((price as int) * (row[3] as int) + 500) ~/ 1000;
    await record(q, 'bid', code, org, revision + 1, {
      'lot': lot,
      'revision': valid.single[1],
      'price': price,
      'yieldCost': price * 10000 ~/ yieldBp,
      'landed': amount + freight + 5000 + 1500 + 2000 + 500,
      'risk': 10000 - (await supplierProfile(q, org, row[6]))['lower'] as int,
      'freight': freight,
      'yieldBp': yieldBp,
    });
    if (revision >= 4)
      await record(q, 'anomaly', code, org, revision + 1, {
        'rule': 'RAPID_BID_REVISIONS',
      });
    return {
      'resource_id': code,
      'revision': revision + 1,
      'status': 'Sealed',
      'next_action': 'trade',
    };
  }
  if (row[0] != org) throw Refusal(404, 'unavailable');
  if (!row[5] || row[8] != 1 || body['revision'] != 1)
    throw Refusal(409, 'not_awardable');
  final bids = await q(
    "SELECT DISTINCT ON(actor) payload FROM t2t_commercial WHERE category='bid' AND reference=@code ORDER BY actor,revision DESC",
    {'code': code},
  );
  if (bids.isEmpty) throw Refusal(409, 'no_bids');
  final best = rank(bids.map<Json>((b) => jsonDecode(b[0])).toList()).first;
  final receipt = await propose(
    q,
    {'code': row[1], 'revision': row[7]},
    who,
    bid: {...best, 'window': code, 'grams': row[3]},
  );
  await q('UPDATE t2t_window SET revision=2 WHERE code=@code', {
    'code': code,
  });
  return receipt;
}

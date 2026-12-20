import 'dart:io';
import 'market.dart';
import 'trade.dart';
import 'quality.dart';
import 'delivery.dart';
import 'civic.dart';
import 'ops.dart';
import 'plans.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';
import 'policy.dart';

typedef Json = Map<String, dynamic>;
const uuid = Uuid();
String digest(String input) => sha256.convert(utf8.encode(input)).toString();
Response reply(int status, Json data) => Response(
  status,
  headers: Headers.fromMap({
    'cache-control': ['no-store'],
  }),
  body: Body.fromString(jsonEncode(data), mimeType: MimeType.json),
);
Response error(int status, String code) =>
    reply(status, {'status': code, 'correlation_id': uuid.v4()});
String? header(Request req, String name) => req.headers[name]?.singleOrNull;

class ApiRoute extends Route {
  final Api api;
  final String action;
  ApiRoute(this.api, this.action)
    : super(
        methods: {
          (action == 'demo' || action == 'command') ? Method.post : Method.get,
        },
      );
  @override
  Future<Response> handleCall(Session session, Request req) async {
    final watch = Stopwatch()..start();
    Response result;
    try {
      if (header(req, 'x-t2t-local') != api.secret) {
        result = error(404, 'unavailable');
      } else if (!api.ready) {
        result = error(503, 'starting');
      } else if (action == 'health') {
        final rows = await session.db.unsafeQuery(
          'SELECT current_database(), postgis_version(), count(*) FROM t2t_member',
        );
        result = rows.single[0] != api.database
            ? error(503, 'wrong_database')
            : reply(200, {'status': 'ready', 'seed_clock': seedClock});
      } else if (action == 'demo') {
        result = await api.signIn(session, req);
      } else {
        final identity = await api.current(session, req);
        if (identity == null) {
          result = error(401, 'session_required');
        } else {
          result = switch (action) {
            'ops' => await opsView(session, identity),
            'metrics' => await metricsView(session, identity),
            'export' => await exportView(session, req, identity),
            'launch' => launchView(identity),
            'civic' => await civicView(session, identity),
            'trips' => await deliveries(session, identity),
            'quality' => await qualityView(session, identity),
            'trade' => await tradeView(session, identity),
            'plan' => await viewPlan(session, req, identity),
            'market' => await browse(session, req, identity),
            'command' => await command(session, req, identity),
            _ => reply(200, identity),
          };
        }
      }
    } on FormatException {
      result = error(422, 'invalid_input');
    } catch (e, st) {
      if (session.serverpod.runMode == 'test') {
        stderr.writeln('Failure ${e.runtimeType} $st');
      }
      session.log(
        'T2T request failed: ${e.runtimeType}',
        level: LogLevel.error,
        stackTrace: st,
      );
      result = error(503, 'unavailable');
    } finally {
      watch.stop();
    }
    telemetry.record(action, watch.elapsedMilliseconds, result.statusCode);
    return result;
  }
}

class Api {
  bool ready = false;
  final String secret;
  final String database;
  Api(this.secret, this.database);
  final attempts = <DateTime>[];

  Future<Json?> current(Session session, Request req) async {
    final auth = header(req, 'authorization');
    if (auth == null || !auth.startsWith('Bearer ')) return null;
    final rows = await session.db.unsafeQuery('''
 SELECT m.person,m.organisation,m.role,m.revision FROM t2t_member m
 JOIN t2t_session s ON s."memberId"=m.id
 WHERE s."tokenDigest"=@token AND s."expiresAt">now()
 ''', parameters: QueryParameters.named({'token': digest(auth.substring(7))}));
    if (rows.isEmpty) return null;
    final r = rows.single;
    return {
      'person': r[0],
      'organisation': r[1],
      'role': r[2],
      'revision': r[3],
    };
  }

  Future<Response> signIn(Session session, Request req) async {
    final key = header(req, 'idempotency-key') ?? '';
    if (!RegExp(r'^[a-zA-Z0-9_-]{16,96}$').hasMatch(key))
      return error(422, 'invalid_key');
    final raw = utf8.decode(await req.body.readAll(maxLength: 2048));
    final body = jsonDecode(raw);
    if (body is! Json || body.length != 1 || !roles.contains(body['role']))
      return error(422, 'invalid_role');
    final role = body['role'] as String;
    final org = role.startsWith('seller')
        ? 'supplier-${role.substring(6)}'
        : 'org-$role';
    final now = DateTime.timestamp();
    attempts.removeWhere((t) => now.difference(t).inMinutes >= 1);
    if (attempts.length >= 60) return error(429, 'throttled');
    attempts.add(now);
    final fingerprint = digest(raw);
    // Bind replays to a random local request key without storing a bearer credential.
    final token = Hmac(
      sha256,
      utf8.encode(secret),
    ).convert(utf8.encode('demo:$key')).toString();
    return session.db.transaction((tx) async {
      Future<DatabaseResult> query(String sql, Json args) =>
          session.db.unsafeQuery(
            sql,
            transaction: tx,
            parameters: QueryParameters.named(args),
          );
      await query('SELECT pg_advisory_xact_lock(hashtextextended(@key,0))', {
        'key': key,
      });
      final prev = await query(
        '''SELECT fingerprint,response FROM t2t_receipt WHERE scope='demo' AND "requestKey"=@key''',
        {'key': key},
      );
      if (prev.isNotEmpty) {
        if (prev.single[0] != fingerprint)
          return error(409, 'idempotency_conflict');
        return reply(200, {...jsonDecode(prev.single[1]), 'token': token});
      }
      final member = await query(
        '''INSERT INTO t2t_member(person,organisation,role,revision)
 VALUES(@person,@org,@role,1) ON CONFLICT(person,organisation) DO NOTHING''',
        {'person': 'demo-$role', 'org': org, 'role': role},
      );
      if (member.affectedRowCount > 1) throw StateError('invalid identity');
      final id = (await query(
        'SELECT id FROM t2t_member WHERE person=@p AND organisation=@o',
        {'p': 'demo-$role', 'o': org},
      )).single[0];
      final sid = (await query(
        '''INSERT INTO t2t_session("tokenDigest","memberId","expiresAt",revision)
 VALUES(@digest,@id,now()+interval '8 hours',1) RETURNING id''',
        {'digest': digest(token), 'id': id},
      )).single[0];
      final event = uuid.v4();
      final receipt = {
        'resource_id': 'session-$sid',
        'event_id': event,
        'revision': 1,
        'status': 'signed_in',
        'next_action': 'home',
        'correlation_id': uuid.v4(),
      };
      await query(
        '''INSERT INTO t2t_event("eventKey","memberId",action,"createdAt",data)
 VALUES(@event,@id,'session.created',now(),@data)''',
        {
          'event': event,
          'id': id,
          'data': jsonEncode({'role': role}),
        },
      );
      await query(
        'INSERT INTO t2t_outbox("eventKey",revision) VALUES(@event,1)',
        {'event': event},
      );
      await query(
        '''INSERT INTO t2t_receipt(scope,"requestKey",fingerprint,response,"createdAt")
 VALUES('demo',@key,@fp,@response,now())''',
        {'key': key, 'fp': fingerprint, 'response': jsonEncode(receipt)},
      );
      return reply(200, {...receipt, 'token': token});
    });
  }
}

Future<AuthenticationInfo?> authenticate(Session session, String token) async {
  if (!RegExp(r'^[a-f0-9]{64}$').hasMatch(token)) return null;
  final rows = await session.db.unsafeQuery(
    '''SELECT "memberId",id FROM t2t_session
 WHERE "tokenDigest"=@token AND "expiresAt">now()''',
    parameters: QueryParameters.named({'token': digest(token)}),
  );
  if (rows.isEmpty) return null;
  return AuthenticationInfo(
    rows.single[0].toString(),
    {},
    authId: rows.single[1].toString(),
  );
}

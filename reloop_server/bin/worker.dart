import 'dart:async';
import 'dart:io';
import 'package:postgres/postgres.dart';
import 'package:t2t_server/src/policy.dart';

Future<void> main() async {
  final mode = Platform.environment['T2T_MODE'] ?? '';
  guardMode(mode, true);
  final test = mode == 'test';
  final key = test ? 'T2T_TEST_PASSWORD=' : 'T2T_DEMO_PASSWORD=';
  final secret = File('../infra/.env')
      .readAsLinesSync()
      .firstWhere((s) => s.startsWith(key))
      .substring(key.length);
  final conn = await Connection.open(
    Endpoint(
      host: '127.0.0.1',
      port: test ? 55433 : 55432,
      database: test ? 't2t_test' : 't2t_demo',
      username: 'postgres',
      password: secret,
    ),
    settings: ConnectionSettings(sslMode: SslMode.disable),
  );
  try {
    do {
      while (await expireNext(conn)) {}
      // Local session audit notifications only. Never acknowledge other event kinds.
      final batch = await conn.execute('''
 WITH pending AS (
 SELECT o.id FROM t2t_outbox o JOIN t2t_event e USING ("eventKey")
 WHERE o."sentAt" IS NULL AND e.action='session.created'
 ORDER BY o.id LIMIT 50 FOR UPDATE OF o SKIP LOCKED
 )
 UPDATE t2t_outbox o SET "sentAt"=now(),revision=revision+1 FROM pending
 WHERE o.id=pending.id RETURNING pg_notify('t2t_session_audit',o."eventKey")
 ''');
      stdout.writeln('Local audit notifications: ${batch.length}');
      if (Platform.environment['T2T_ONCE'] == 'true') break;
      await Future<void>.delayed(const Duration(seconds: 5));
    } while (true);
  } finally {
    await conn.close();
  }
}

Future<bool> expireNext(Connection conn) => conn.runTx((tx) async {
  final item = await tx.execute(
    """SELECT code,demand,owner FROM t2t_plan WHERE state='Held' AND expires<=now()
 ORDER BY expires,code LIMIT 1 FOR UPDATE SKIP LOCKED""",
  );
  if (item.isEmpty) return false;
  final plan = item.single[0];
  final demand = item.single[1];
  final params = {'plan': plan, 'demand': demand};
  await tx.execute(
    Sql.named('SELECT id FROM t2t_listing WHERE code=@demand FOR UPDATE'),
    parameters: {'demand': demand},
  );
  await tx.execute(
    Sql.named(
      '''SELECT id FROM t2t_listing WHERE code IN (SELECT lot FROM t2t_allocation WHERE plan=@plan)
 ORDER BY code FOR UPDATE''',
    ),
    parameters: {'plan': plan},
  );
  await tx.execute(
    "SELECT id FROM t2t_capacity WHERE route='pilot' FOR UPDATE",
  );
  final released = await tx.execute(
    Sql.named(
      """WITH released AS (
 UPDATE t2t_allocation SET state='Expired',revision=revision+1 WHERE plan=@plan AND state='Held' RETURNING lot,grams
 ), delta AS (SELECT lot,grams FROM released UNION ALL SELECT @demand,sum(grams)::bigint FROM released)
 UPDATE t2t_listing l SET held=l.held-d.grams, revision=l.revision+1 FROM delta d WHERE l.code=d.lot RETURNING l.code,l.held,d.grams""",
    ),
    parameters: params,
  );
  if (released.length < 2 || released.any((r) => (r[1] as int) < 0))
    throw StateError('Invalid hold');
  final grams = released.singleWhere((r) => r[0] == demand)[2];
  await tx.execute(
    Sql.named(
      "UPDATE t2t_capacity SET available=available+@grams,revision=revision+1 WHERE route='pilot'",
    ),
    parameters: {'grams': grams},
  );
  await tx.execute(
    Sql.named(
      "UPDATE t2t_plan SET state='Expired',revision=revision+1 WHERE code=@plan",
    ),
    parameters: {'plan': plan},
  );
  await tx.execute(
    Sql.named("""WITH e AS (
 INSERT INTO t2t_event("eventKey","memberId",action,"createdAt",data)
 SELECT gen_random_uuid()::text,id,'expired',now(),@plan FROM t2t_member WHERE organisation=@org RETURNING "eventKey")
 INSERT INTO t2t_outbox("eventKey",revision) SELECT "eventKey",1 FROM e"""),
    parameters: {'plan': plan, 'org': item.single[2]},
  );
  return true;
});

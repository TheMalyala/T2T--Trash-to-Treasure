import 'dart:io';
import 'package:postgres/postgres.dart';
import 'package:t2t_server/src/policy.dart';

Future<void> main() async {
  final mode = Platform.environment['T2T_MODE'] ?? '';
  final config = File('../infra/.env').readAsLinesSync();
  final test = mode == 'test';
  final key = test ? 'T2T_TEST_PASSWORD=' : 'T2T_DEMO_PASSWORD=';
  final connection = await Connection.open(
    Endpoint(
      host: '127.0.0.1',
      port: test ? 55433 : 55432,
      database: test ? 't2t_test' : 't2t_demo',
      username: 'postgres',
      password: config
          .firstWhere((s) => s.startsWith(key))
          .substring(key.length),
    ),
    settings: ConnectionSettings(sslMode: SslMode.disable),
  );
  try {
    await connection.runTx((tx) async {
      final name =
          (await tx.execute('SELECT current_database()')).single.single
              as String;
      guardReset(name, mode);
      await tx.execute(
        'TRUNCATE t2t_incident,t2t_points,t2t_report,t2t_trip,t2t_ledger,t2t_assessment,t2t_commercial,t2t_window,t2t_plan,t2t_capacity,t2t_allocation,t2t_listing,t2t_session,t2t_receipt,t2t_outbox,t2t_event,t2t_member RESTART IDENTITY',
      );
    });
  } finally {
    await connection.close();
  }
}

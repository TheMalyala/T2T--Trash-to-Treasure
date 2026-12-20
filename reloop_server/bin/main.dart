import 'package:t2t_server/src/market.dart';
import 'dart:io';
import 'package:serverpod/serverpod.dart';
import 'package:t2t_server/src/generated/protocol.dart';
import 'package:t2t_server/src/generated/endpoints.dart';
import 'package:t2t_server/src/policy.dart';
import 'package:t2t_server/src/api.dart';

Future<void> main(List<String> args) async {
  final env = Platform.environment;
  final demo = env['T2T_DEMO'] == 'true';
  final mode = env['T2T_MODE'] ?? 'production';
  guardMode(mode, demo);
  if (!demo)
    throw StateError(
      'Live identity provider is not configured. Refusing startup.',
    );
  final secret = env['T2T_PROXY_KEY'] ?? '';
  if (secret.length < 32) throw StateError('Missing local proxy key');
  final pod = Serverpod(
    ['--mode', mode, '--apply-migrations'],
    Protocol(),
    Endpoints(),
    authenticationHandler: authenticate,
  );
  guardMode(pod.runMode, demo);
  final database = mode == 'test' ? 't2t_test' : 't2t_demo';
  if (pod.config.database?.name != database)
    throw StateError('Unexpected database');
  final api = Api(secret, database);
  for (final path in [
    'health',
    'demo',
    'session',
    'plan',
    'trade',
    'quality',
    'trips',
    'civic',
    'ops',
    'metrics',
    'export',
    'launch',
    'market',
    'command',
  ]) {
    pod.webServer.addRoute(ApiRoute(api, path), '/api/$path');
  }
  await pod.start();
  final session = await pod.createSession();
  try {
    await seed(session);
    api.ready = true;
  } finally {
    await session.close();
  }
}

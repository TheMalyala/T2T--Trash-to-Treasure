import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Read endpoints backing the aerial live circular economy network & category catalog.
class NetworkEndpoint extends Endpoint {
  Future<List<MaterialCategory>> listCategories(Session session) {
    return MaterialCategory.db.find(session, orderBy: (c) => c.id);
  }

  Future<List<NetworkNode>> listNodes(Session session) {
    return NetworkNode.db.find(session, orderBy: (n) => n.id);
  }

  Future<List<NetworkRoute>> listRoutes(Session session) {
    return NetworkRoute.db.find(session, orderBy: (r) => r.id);
  }
}

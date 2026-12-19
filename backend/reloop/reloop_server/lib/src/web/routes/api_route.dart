import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../../endpoints/admin_endpoint.dart';
import '../../endpoints/ai_engine_endpoint.dart';
import '../../endpoints/collector_endpoint.dart';
import '../../endpoints/community_endpoint.dart';
import '../../endpoints/consumer_endpoint.dart';
import '../../endpoints/exchange_endpoint.dart';
import '../../endpoints/network_endpoint.dart';
import '../../endpoints/producer_endpoint.dart';
import '../../endpoints/rental_repair_endpoint.dart';
import '../../endpoints/tracking_endpoint.dart';
import '../../endpoints/user_endpoint.dart';
import '../../generated/protocol.dart';
import '../../services/seed_service.dart';

/// Unified REST/JSON API bridge mounted on `/api/**` so the React/TypeScript frontend
/// talks directly to the exact same Serverpod endpoints and PostgreSQL database.
class ReLoopApiRoute extends Route {
  ReLoopApiRoute()
      : super(
          methods: {
            Method.get,
            Method.post,
            Method.put,
            Method.patch,
            Method.delete,
            Method.options,
          },
        );

  final _user = UserEndpoint();
  final _producer = ProducerEndpoint();
  final _collector = CollectorEndpoint();
  final _consumer = ConsumerEndpoint();
  final _ai = AiEngineEndpoint();
  final _exchange = ExchangeEndpoint();
  final _tracking = TrackingEndpoint();
  final _rentalRepair = RentalRepairEndpoint();
  final _community = CommunityEndpoint();
  final _admin = AdminEndpoint();
  final _network = NetworkEndpoint();

  static final Headers _corsHeaders = Headers.fromMap({
    'access-control-allow-origin': ['*'],
    'access-control-allow-methods': ['GET, POST, PUT, PATCH, DELETE, OPTIONS'],
    'access-control-allow-headers': [
      'Origin, Content-Type, Accept, Authorization',
    ],
    'access-control-max-age': ['86400'],
  });

  static Response _jsonResponse(int statusCode, Object? data) {
    return Response(
      statusCode,
      headers: _corsHeaders,
      body: Body.fromString(
        jsonEncode(data),
        mimeType: MimeType.json,
      ),
    );
  }

  static Future<Map<String, dynamic>> _readBody(Request request) async {
    final raw = await request.readAsString();
    if (raw.trim().isEmpty) return <String, dynamic>{};
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : <String, dynamic>{};
  }

  static String? _extractToken(Request request) {
    final authValues = request.headers['authorization'];
    if (authValues == null || authValues.isEmpty) return null;
    final header = authValues.first;
    return header.startsWith('Bearer ') ? header.substring(7).trim() : header;
  }

  static double _asDouble(dynamic v, [double fallback = 0]) {
    if (v is num) return v.toDouble();
    if (v is String) return double.tryParse(v) ?? fallback;
    return fallback;
  }

  static int _asInt(dynamic v, [int fallback = 0]) {
    if (v is int) return v;
    if (v is num) return v.round();
    if (v is String) return int.tryParse(v) ?? fallback;
    return fallback;
  }

  static List<String> _asStringList(dynamic v) {
    if (v is List) return v.map((e) => e.toString()).toList();
    return const [];
  }

  @override
  Future<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.options) {
      return Response(204, headers: _corsHeaders);
    }

    // Ensure seed data exists on first API hit in case server booted before DB ready.
    await SeedService.seedIfEmpty(session);

    final method = request.method;
    final path = request.url.path.startsWith('/')
        ? request.url.path
        : '/${request.url.path}';
    final query = request.url.queryParameters;
    final token = _extractToken(request);

    try {
      // Health
      if (method == Method.get && path == '/api/health') {
        return _jsonResponse(200, {
          'status': 'ok',
          'service': 'reloop_server',
          'framework': 'Serverpod 4.2.0',
          'database': 'PostgreSQL',
          'timestamp': DateTime.now().toUtc().toIso8601String(),
        });
      }

      // Categories & Aerial Network
      if (method == Method.get && path == '/api/categories') {
        final rows = await _network.listCategories(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/network/nodes') {
        final rows = await _network.listNodes(session);
        return _jsonResponse(200, rows.map(_mapNode).toList());
      }
      if (method == Method.get && path == '/api/network/routes') {
        final rows = await _network.listRoutes(session);
        return _jsonResponse(200, rows.map(_mapRoute).toList());
      }

      // Auth & Users
      if (method == Method.post && path == '/api/auth/register') {
        final body = await _readBody(request);
        final res = await _user.register(
          session,
          email: (body['email'] ?? '').toString(),
          password: (body['password'] ?? '').toString(),
          fullName: (body['fullName'] ?? '').toString(),
          role: (body['role'] ?? 'producer').toString(),
          phone: body['phone']?.toString(),
        );
        return _jsonResponse(201, res.toJson());
      }
      if (method == Method.post && path == '/api/auth/login') {
        final body = await _readBody(request);
        final res = await _user.login(
          session,
          email: (body['email'] ?? '').toString(),
          password: (body['password'] ?? '').toString(),
        );
        return _jsonResponse(200, res.toJson());
      }
      if (method == Method.get && path == '/api/auth/me') {
        final res = await _user.me(session, token: token);
        return _jsonResponse(200, res.toJson());
      }
      if (method == Method.put && path == '/api/users/profile') {
        final body = await _readBody(request);
        final res = await _user.updateProfile(
          session,
          token: token,
          fullName: body['fullName']?.toString(),
          phone: body['phone']?.toString(),
          bio: body['bio']?.toString(),
          address: body['address']?.toString(),
          city: body['city']?.toString(),
          zone: body['zone']?.toString(),
          vehicleType: body['vehicleType']?.toString(),
        );
        return _jsonResponse(200, res.toJson());
      }
      if (method == Method.post && path == '/api/users/business') {
        final body = await _readBody(request);
        final res = await _user.upsertBusinessProfile(
          session,
          token: token,
          businessName: (body['businessName'] ?? '').toString(),
          businessType: (body['businessType'] ?? 'producer').toString(),
          address: (body['address'] ?? '').toString(),
          registrationNumber: body['registrationNumber']?.toString(),
          gstOrTaxId: body['gstOrTaxId']?.toString(),
          eprLicenseNumber: body['eprLicenseNumber']?.toString(),
          zone: body['zone']?.toString(),
          capacityKgPerDay: _asDouble(body['capacityKgPerDay']),
        );
        return _jsonResponse(200, res.toJson());
      }
      if (method == Method.post && path == '/api/users/verification-documents') {
        final body = await _readBody(request);
        final res = await _user.submitVerificationDocument(
          session,
          token: token,
          documentType: (body['documentType'] ?? 'license').toString(),
          documentUrl: (body['documentUrl'] ?? '').toString(),
          documentNumber: body['documentNumber']?.toString(),
        );
        return _jsonResponse(201, res.toJson());
      }

      // Marketplace Listings (Consumer explore + Producer create/update/delete)
      if (method == Method.get && path == '/api/marketplace/listings') {
        final rows = await _consumer.exploreMaterials(
          session,
          listingType: query['type'],
          categorySlug: query['category'],
          query: query['q'],
          grade: query['grade'],
          minPrice: query['minPrice'] != null
              ? double.tryParse(query['minPrice']!)
              : null,
          maxPrice: query['maxPrice'] != null
              ? double.tryParse(query['maxPrice']!)
              : null,
          onlyVerified: query['verified'] == 'true',
        );
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.post && path == '/api/marketplace/listings') {
        final body = await _readBody(request);
        final created = await _producer.createMaterial(
          session,
          token: token,
          title: (body['title'] ?? '').toString(),
          categorySlug: (body['material'] ?? body['category'] ?? 'carton waste')
              .toString(),
          quantityKg: _asDouble(body['quantityKg'], 250),
          pricePerKg: _asDouble(body['pricePerKg'], 14),
          description: (body['description'] ??
                  'Freshly listed through ReLoop Exchange with QR-ready traceability enabled.')
              .toString(),
          location:
              (body['location'] ?? 'Harbor Tech Commons · Zone B').toString(),
          grade: (body['grade'] ?? 'Sorted').toString(),
          listingType: (body['type'] ?? 'sell').toString(),
          isIndustrialSurplus: body['isIndustrialSurplus'] == true,
          sellerName: body['seller']?.toString(),
          sellerRole: body['sellerRole']?.toString(),
        );
        return _jsonResponse(201, created.toJson());
      }
      if (method == Method.post && path == '/api/marketplace/offers') {
        final body = await _readBody(request);
        final offer = await _consumer.makeOffer(
          session,
          token: token,
          materialId: _asInt(body['materialId']),
          quantityKg: body['quantityKg'] != null
              ? _asDouble(body['quantityKg'])
              : null,
          offeredPricePerKg: body['offeredPricePerKg'] != null
              ? _asDouble(body['offeredPricePerKg'])
              : null,
          message: body['message']?.toString(),
        );
        return _jsonResponse(201, offer.toJson());
      }
      if (method == Method.get && path == '/api/producer/analytics') {
        final analytics = await _producer.getProducerAnalytics(
          session,
          token: token,
        );
        return _jsonResponse(200, analytics.toJson());
      }
      if (method == Method.get && path == '/api/orders') {
        final rows = await _consumer.listOrders(session, token: token);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/transactions') {
        final rows = await _consumer.listTransactions(session, token: token);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }

      // Collectors & Pickups
      if (method == Method.get && path == '/api/collectors') {
        final rows = await _collector.listCollectors(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/pickups') {
        final rows = await _collector.listPickups(
          session,
          status: query['status'],
        );
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.post && path == '/api/pickups') {
        final body = await _readBody(request);
        final created = await _collector.bookPickup(
          session,
          token: token,
          address: (body['address'] ?? 'Harbor District').toString(),
          materials: _asStringList(body['materials']),
          estimatedKg: _asDouble(body['estimatedKg'], 40),
          slot: (body['slot'] ?? 'Today, 18:00 – 20:00').toString(),
          notes: body['notes']?.toString(),
          preferredCollectorId: body['preferredCollectorId'] != null
              ? _asInt(body['preferredCollectorId'])
              : null,
        );
        return _jsonResponse(201, created.toJson());
      }
      if (method == Method.post && path == '/api/collections/record') {
        final body = await _readBody(request);
        final rec = await _collector.recordCollection(
          session,
          token: token,
          collectionRequestId: _asInt(body['collectionRequestId']),
          collectedWeightKg: _asDouble(body['collectedWeightKg']),
          isPartial: body['isPartial'] == true,
          confirmDelivery: body['confirmDelivery'] == true,
          notes: body['notes']?.toString(),
        );
        return _jsonResponse(201, rec.toJson());
      }

      // Traceability
      if (method == Method.get && path == '/api/traceability') {
        final rows = await _tracking.listTraceRecords(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path.startsWith('/api/traceability/')) {
        final trackingId = Uri.decodeComponent(
          path.substring('/api/traceability/'.length),
        );
        final rec = await _tracking.getByTrackingId(session, trackingId);
        if (rec == null) {
          return _jsonResponse(404, {
            'error': 'Tracking record not found',
            'code': 'NOT_FOUND',
          });
        }
        return _jsonResponse(200, rec.toJson());
      }
      if (method == Method.post && path == '/api/traceability/lifecycle') {
        final body = await _readBody(request);
        final updated = await _tracking.updateLifecycleStatus(
          session,
          token: token,
          trackingId: (body['trackingId'] ?? '').toString(),
          stepNumber: _asInt(body['stepNumber']),
          location: (body['location'] ?? '').toString(),
          note: (body['note'] ?? '').toString(),
        );
        return _jsonResponse(200, updated.toJson());
      }

      // AI Decision Engine
      if (method == Method.post && path == '/api/ai/classify') {
        final body = await _readBody(request);
        final res = await _ai.classifyAndRecommend(
          session,
          title: (body['title'] ?? '').toString(),
          description: (body['description'] ?? '').toString(),
          categoryHint: body['categoryHint']?.toString(),
          condition: (body['condition'] ?? 'sorted').toString(),
        );
        return _jsonResponse(200, res.toJson());
      }
      if (method == Method.post && path == '/api/ai/estimate-price') {
        final body = await _readBody(request);
        final res = await _ai.estimatePrice(
          session,
          categorySlug: (body['categorySlug'] ?? 'carton waste').toString(),
          quantityKg: _asDouble(body['quantityKg'], 100),
          grade: (body['grade'] ?? 'Sorted').toString(),
        );
        return _jsonResponse(200, res.toJson());
      }

      // Cross-Industry Exchange
      if (method == Method.get && path == '/api/exchange/industries') {
        final rows = await _exchange.listIndustries(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/exchange/surplus') {
        final rows = await _exchange.listIndustrialSurplus(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/exchange/requirements') {
        final rows = await _exchange.listIndustryRequirements(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/exchange/pools') {
        final rows = await _exchange.listMaterialPools(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }

      // Rental & Repair
      if (method == Method.get && path == '/api/rentals') {
        final rows = await _rentalRepair.listRentalListings(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/repairs') {
        final rows = await _rentalRepair.listRepairServices(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }

      // Community & Admin
      if (method == Method.get && path == '/api/community/wallet') {
        final w = await _community.getRewardWallet(session, token: token);
        return _jsonResponse(200, w.toJson());
      }
      if (method == Method.get && path == '/api/community/notifications') {
        final rows = await _community.listNotifications(session, token: token);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/admin/facilities') {
        final rows = await _admin.listFacilities(session);
        return _jsonResponse(200, rows.map((e) => e.toJson()).toList());
      }
      if (method == Method.get && path == '/api/admin/analytics') {
        final snap = await _admin.getPlatformAnalytics(session, token: token);
        return _jsonResponse(200, snap.toJson());
      }

      return _jsonResponse(404, {
        'error': 'API endpoint not found: $path',
        'code': 'NOT_FOUND',
      });
    } on ReLoopException catch (e) {
      return _jsonResponse(e.statusCode, {
        'error': e.message,
        'code': e.code,
      });
    } catch (e, st) {
      session.log('API error on $path: $e', exception: e, stackTrace: st);
      return _jsonResponse(500, {
        'error': 'Internal server error',
        'code': 'INTERNAL_ERROR',
      });
    }
  }

  static Map<String, dynamic> _mapNode(NetworkNode n) {
    List<dynamic> materials = const [];
    List<dynamic> details = const [];
    try {
      materials = jsonDecode(n.materialsJson) as List<dynamic>;
    } catch (_) {}
    try {
      details = jsonDecode(n.detailsJson) as List<dynamic>;
    } catch (_) {}
    return {
      'id': n.nodeKey,
      'role': n.role,
      'name': n.name,
      'zone': n.zone,
      'x': n.coordX,
      'y': n.coordY,
      'accent': n.accent,
      'materials': materials,
      'summary': n.summary,
      'capacityLabel': n.capacityLabel,
      'status': n.status,
      'details': details,
      'icon': n.icon,
      'isPrimary': n.isPrimary,
    };
  }

  static Map<String, dynamic> _mapRoute(NetworkRoute r) {
    List<dynamic>? waypoints;
    if (r.waypointsJson != null && r.waypointsJson!.isNotEmpty) {
      try {
        waypoints = jsonDecode(r.waypointsJson!) as List<dynamic>;
      } catch (_) {}
    }
    return {
      'id': r.routeKey,
      'from': r.fromNodeKey,
      'to': r.toNodeKey,
      'material': r.materialSlug,
      'path': r.pathSvg,
      'trailPath': ?r.trailPathSvg,
      'volumeKg': r.volumeKg,
      'eta': r.eta,
      'co2SavedKg': r.co2SavedKg,
      'isPrimary': r.isPrimary,
      'waypoints': ?waypoints,
    };
  }
}

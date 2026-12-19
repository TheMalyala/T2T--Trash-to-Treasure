import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

/// Cryptographic hashing, signed bearer token management, and RBAC enforcement.
abstract final class SecurityService {
  static final Random _secureRandom = Random.secure();
  static const int _iterations = 4096;
  static const String _defaultDevSecret =
      'reloop-dev-hmac-secret-change-in-production-2026';

  static String generateSalt([int byteLength = 16]) {
    final bytes = List<int>.generate(
      byteLength,
      (_) => _secureRandom.nextInt(256),
    );
    return base64UrlEncode(bytes);
  }

  /// Iterated HMAC-SHA256 password hash (no external dependency beyond `crypto`).
  static String hashPassword(String password, String salt) {
    final key = utf8.encode(salt);
    List<int> digest = utf8.encode('$salt:$password');
    final hmac = Hmac(sha256, key);
    for (var i = 0; i < _iterations; i++) {
      digest = hmac.convert(digest).bytes;
    }
    return base64UrlEncode(digest);
  }

  static bool verifyPassword(String password, String salt, String expectedHash) {
    final candidate = hashPassword(password, salt);
    return _constantTimeEquals(candidate, expectedHash);
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    var diff = 0;
    for (var i = 0; i < a.length; i++) {
      diff |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diff == 0;
  }

  static String _signingSecret(Session session) {
    return session.passwords['reloopJwtSecret'] ?? _defaultDevSecret;
  }

  /// Issues a signed stateless access token compatible with both REST & RPC calls.
  static ({String token, DateTime expiresAt}) issueToken(
    Session session,
    AppUser user,
    List<String> roles, {
    Duration ttl = const Duration(days: 7),
  }) {
    final expiresAt = DateTime.now().toUtc().add(ttl);
    final header = base64UrlEncode(
      utf8.encode(jsonEncode({'alg': 'HS256', 'typ': 'RLP'})),
    );
    final payload = base64UrlEncode(
      utf8.encode(
        jsonEncode({
          'sub': user.id,
          'email': user.email,
          'role': user.primaryRole,
          'roles': roles,
          'verified': user.isVerified,
          'exp': expiresAt.millisecondsSinceEpoch ~/ 1000,
        }),
      ),
    );
    final signingInput = '$header.$payload';
    final sigBytes = Hmac(
      sha256,
      utf8.encode(_signingSecret(session)),
    ).convert(utf8.encode(signingInput)).bytes;
    final signature = base64UrlEncode(sigBytes);
    return (token: '$signingInput.$signature', expiresAt: expiresAt);
  }

  /// Verifies and decodes a token issued by [issueToken].
  static Map<String, dynamic>? verifyToken(Session session, String? rawToken) {
    if (rawToken == null || rawToken.trim().isEmpty) return null;
    final token = rawToken.startsWith('Bearer ')
        ? rawToken.substring(7).trim()
        : rawToken.trim();
    final parts = token.split('.');
    if (parts.length != 3) return null;

    final signingInput = '${parts[0]}.${parts[1]}';
    final expectedSig = base64UrlEncode(
      Hmac(
        sha256,
        utf8.encode(_signingSecret(session)),
      ).convert(utf8.encode(signingInput)).bytes,
    );
    if (!_constantTimeEquals(parts[2], expectedSig)) return null;

    try {
      final padded = base64Url.normalize(parts[1]);
      final map = jsonDecode(utf8.decode(base64Url.decode(padded)));
      if (map is! Map<String, dynamic>) return null;
      final exp = map['exp'];
      if (exp is int && DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000 > exp) {
        return null;
      }
      return map;
    } catch (_) {
      return null;
    }
  }

  /// Extracts the authenticated [AppUser] from either an explicit token or
  /// Serverpod's built-in `session.authenticated`.
  static Future<AppUser> requireUser(
    Session session, {
    String? token,
  }) async {
    final user = await resolveUser(session, token: token);
    if (user == null) {
      throw ReLoopException(
        message: 'Authentication required. Please sign in.',
        code: 'UNAUTHORIZED',
        statusCode: 401,
      );
    }
    if (user.status != 'active') {
      throw ReLoopException(
        message: 'Account is ${user.status}. Contact support.',
        code: 'ACCOUNT_DISABLED',
        statusCode: 403,
      );
    }
    return user;
  }

  static Future<AppUser?> resolveUser(
    Session session, {
    String? token,
  }) async {
    final claims = verifyToken(session, token);
    if (claims != null && claims['sub'] is int) {
      return AppUser.db.findById(session, claims['sub'] as int);
    }
    final authInfo = session.authenticated;
    if (authInfo != null) {
      final found = await AppUser.db.findFirstRow(
        session,
        where: (u) => u.authUserId.equals(authInfo.userIdentifier),
      );
      if (found != null) return found;
    }
    return null;
  }

  static Future<List<String>> getActiveRoles(
    Session session,
    int userId,
    String primaryRole,
  ) async {
    final assignments = await UserRoleAssignment.db.find(
      session,
      where: (r) => r.userId.equals(userId) & r.isActive.equals(true),
    );
    final roles = <String>{primaryRole.toLowerCase()};
    for (final a in assignments) {
      roles.add(a.role.toLowerCase());
    }
    return roles.toList()..sort();
  }

  static Future<AppUser> requireAnyRole(
    Session session,
    List<String> allowedRoles, {
    String? token,
  }) async {
    final user = await requireUser(session, token: token);
    final roles = await getActiveRoles(session, user.id!, user.primaryRole);
    final normalizedAllowed = allowedRoles.map((r) => r.toLowerCase()).toSet();
    final hasAccess =
        roles.contains(ReLoopRoles.admin) ||
        roles.any(normalizedAllowed.contains);
    if (!hasAccess) {
      throw ReLoopException(
        message:
            'Forbidden: requires one of [${allowedRoles.join(', ')}] roles.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }
    return user;
  }

  static void requireOwnershipOrAdmin(
    AppUser user,
    List<String> roles,
    int resourceOwnerId, {
    String resourceName = 'resource',
  }) {
    if (user.id == resourceOwnerId || roles.contains(ReLoopRoles.admin)) {
      return;
    }
    throw ReLoopException(
      message: 'Forbidden: you do not own this $resourceName.',
      code: 'FORBIDDEN_OWNERSHIP',
      statusCode: 403,
    );
  }

  static void validateRestrictedCategory(
    AppUser user,
    MaterialCategory category,
    List<String> roles,
  ) {
    if (category.isRestricted &&
        !user.isVerified &&
        !roles.contains(ReLoopRoles.admin)) {
      throw ReLoopException(
        message:
            'Restricted category "${category.label}" requires a verified account or EPR compliance approval.',
        code: 'RESTRICTED_CATEGORY',
        statusCode: 403,
      );
    }
  }

  static UserPublicDto toPublicUser(AppUser user, List<String> roles) {
    return UserPublicDto(
      id: user.id!,
      email: user.email,
      fullName: user.fullName,
      phone: user.phone,
      primaryRole: user.primaryRole,
      roles: roles,
      status: user.status,
      isVerified: user.isVerified,
      createdAt: user.createdAt,
    );
  }
}

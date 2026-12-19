import 'package:reloop_shared/reloop_shared.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/reloop_service.dart';
import '../services/security_service.dart';

/// User management, authentication, RBAC, business profile, and KYC endpoints.
class UserEndpoint extends Endpoint {
  Future<AuthResponse> register(
    Session session, {
    required String email,
    required String password,
    required String fullName,
    String role = 'producer',
    String? phone,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    if (!ReLoopValidators.isValidEmail(cleanEmail)) {
      throw ReLoopException(
        message: 'Invalid email address.',
        code: 'INVALID_EMAIL',
        statusCode: 400,
      );
    }
    if (password.length < 8) {
      throw ReLoopException(
        message: 'Password must be at least 8 characters.',
        code: 'WEAK_PASSWORD',
        statusCode: 400,
      );
    }
    final cleanRole = role.trim().toLowerCase();
    if (!ReLoopRoles.selfAssignable.contains(cleanRole)) {
      throw ReLoopException(
        message: 'Role must be producer, collector, or consumer.',
        code: 'INVALID_ROLE',
        statusCode: 400,
      );
    }

    final existing = await AppUser.db.findFirstRow(
      session,
      where: (u) => u.email.equals(cleanEmail),
    );
    if (existing != null) {
      throw ReLoopException(
        message: 'An account with this email already exists.',
        code: 'EMAIL_EXISTS',
        statusCode: 409,
      );
    }

    final now = DateTime.now().toUtc();
    final salt = SecurityService.generateSalt();
    final hash = SecurityService.hashPassword(password, salt);

    final user = await AppUser.db.insertRow(
      session,
      AppUser(
        email: cleanEmail,
        passwordHash: hash,
        passwordSalt: salt,
        fullName: fullName.trim().isEmpty ? cleanEmail : fullName.trim(),
        phone: phone?.trim(),
        primaryRole: cleanRole,
        status: 'active',
        isVerified: false,
        lastLoginAt: now,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await UserRoleAssignment.db.insertRow(
      session,
      UserRoleAssignment(
        userId: user.id!,
        role: cleanRole,
        isActive: true,
        createdAt: now,
      ),
    );

    await UserProfile.db.insertRow(
      session,
      UserProfile(
        userId: user.id!,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await ReLoopService.ensureRewardWallet(session, user.id!);
    await ReLoopService.notifyUser(
      session,
      userId: user.id!,
      title: 'Welcome to ReLoop',
      message: 'Your $cleanRole account is active. Complete verification to unlock restricted categories like e-waste.',
      category: 'onboarding',
    );

    final roles = [cleanRole];
    final issued = SecurityService.issueToken(session, user, roles);
    return AuthResponse(
      token: issued.token,
      user: SecurityService.toPublicUser(user, roles),
      expiresAt: issued.expiresAt,
    );
  }

  Future<AuthResponse> login(
    Session session, {
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final user = await AppUser.db.findFirstRow(
      session,
      where: (u) => u.email.equals(cleanEmail),
    );
    if (user == null ||
        !SecurityService.verifyPassword(
          password,
          user.passwordSalt,
          user.passwordHash,
        )) {
      throw ReLoopException(
        message: 'Invalid email or password.',
        code: 'INVALID_CREDENTIALS',
        statusCode: 401,
      );
    }
    if (user.status != 'active') {
      throw ReLoopException(
        message: 'Account is ${user.status}.',
        code: 'ACCOUNT_DISABLED',
        statusCode: 403,
      );
    }

    final updated = await AppUser.db.updateRow(
      session,
      user.copyWith(lastLoginAt: DateTime.now().toUtc()),
    );
    final roles = await SecurityService.getActiveRoles(
      session,
      updated.id!,
      updated.primaryRole,
    );
    final issued = SecurityService.issueToken(session, updated, roles);
    return AuthResponse(
      token: issued.token,
      user: SecurityService.toPublicUser(updated, roles),
      expiresAt: issued.expiresAt,
    );
  }

  Future<UserPublicDto> me(Session session, {String? token}) async {
    final user = await SecurityService.requireUser(session, token: token);
    final roles = await SecurityService.getActiveRoles(
      session,
      user.id!,
      user.primaryRole,
    );
    return SecurityService.toPublicUser(user, roles);
  }

  Future<UserProfile> updateProfile(
    Session session, {
    String? token,
    String? fullName,
    String? phone,
    String? bio,
    String? address,
    String? city,
    String? zone,
    String? vehicleType,
    String? acceptedMaterialsJson,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final now = DateTime.now().toUtc();
    if (fullName != null || phone != null) {
      await AppUser.db.updateRow(
        session,
        user.copyWith(
          fullName: fullName?.trim().isNotEmpty == true
              ? fullName!.trim()
              : user.fullName,
          phone: phone?.trim() ?? user.phone,
          updatedAt: now,
        ),
      );
    }

    var profile = await UserProfile.db.findFirstRow(
      session,
      where: (p) => p.userId.equals(user.id!),
    );
    profile ??= await UserProfile.db.insertRow(
      session,
      UserProfile(userId: user.id!, createdAt: now, updatedAt: now),
    );

    return UserProfile.db.updateRow(
      session,
      profile.copyWith(
        bio: bio ?? profile.bio,
        address: address ?? profile.address,
        city: city ?? profile.city,
        zone: zone ?? profile.zone,
        vehicleType: vehicleType ?? profile.vehicleType,
        acceptedMaterialsJson:
            acceptedMaterialsJson ?? profile.acceptedMaterialsJson,
        updatedAt: now,
      ),
    );
  }

  Future<UserRoleAssignment> assignRole(
    Session session, {
    required int targetUserId,
    required String role,
    String? token,
  }) async {
    final actor = await SecurityService.requireUser(session, token: token);
    final actorRoles = await SecurityService.getActiveRoles(
      session,
      actor.id!,
      actor.primaryRole,
    );
    final cleanRole = role.trim().toLowerCase();
    if (!ReLoopValidators.isValidRole(cleanRole)) {
      throw ReLoopException(
        message: 'Invalid role: $role',
        code: 'INVALID_ROLE',
        statusCode: 400,
      );
    }
    if (cleanRole == ReLoopRoles.admin &&
        !actorRoles.contains(ReLoopRoles.admin)) {
      throw ReLoopException(
        message: 'Only admins can grant the admin role.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }
    if (actor.id != targetUserId && !actorRoles.contains(ReLoopRoles.admin)) {
      throw ReLoopException(
        message: 'Forbidden: cannot modify another user’s roles.',
        code: 'FORBIDDEN',
        statusCode: 403,
      );
    }

    final existing = await UserRoleAssignment.db.findFirstRow(
      session,
      where: (r) =>
          r.userId.equals(targetUserId) & r.role.equals(cleanRole),
    );
    if (existing != null) {
      return UserRoleAssignment.db.updateRow(
        session,
        existing.copyWith(isActive: true, assignedByUserId: actor.id),
      );
    }
    return UserRoleAssignment.db.insertRow(
      session,
      UserRoleAssignment(
        userId: targetUserId,
        role: cleanRole,
        assignedByUserId: actor.id,
        isActive: true,
        createdAt: DateTime.now().toUtc(),
      ),
    );
  }

  Future<BusinessProfile> upsertBusinessProfile(
    Session session, {
    required String businessName,
    required String businessType,
    required String address,
    String? registrationNumber,
    String? gstOrTaxId,
    String? eprLicenseNumber,
    String? zone,
    double capacityKgPerDay = 0,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final now = DateTime.now().toUtc();
    final existing = await BusinessProfile.db.findFirstRow(
      session,
      where: (b) => b.userId.equals(user.id!),
    );
    if (existing != null) {
      return BusinessProfile.db.updateRow(
        session,
        existing.copyWith(
          businessName: businessName.trim(),
          businessType: businessType.trim(),
          address: address.trim(),
          registrationNumber: registrationNumber ?? existing.registrationNumber,
          gstOrTaxId: gstOrTaxId ?? existing.gstOrTaxId,
          eprLicenseNumber: eprLicenseNumber ?? existing.eprLicenseNumber,
          zone: zone ?? existing.zone,
          capacityKgPerDay: capacityKgPerDay,
          updatedAt: now,
        ),
      );
    }
    return BusinessProfile.db.insertRow(
      session,
      BusinessProfile(
        userId: user.id!,
        businessName: businessName.trim(),
        businessType: businessType.trim(),
        address: address.trim(),
        registrationNumber: registrationNumber,
        gstOrTaxId: gstOrTaxId,
        eprLicenseNumber: eprLicenseNumber,
        zone: zone,
        capacityKgPerDay: capacityKgPerDay,
        verificationStatus: 'pending',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }

  Future<VerificationDocument> submitVerificationDocument(
    Session session, {
    required String documentType,
    required String documentUrl,
    String? documentNumber,
    int? businessProfileId,
    String? token,
  }) async {
    final user = await SecurityService.requireUser(session, token: token);
    final now = DateTime.now().toUtc();
    return VerificationDocument.db.insertRow(
      session,
      VerificationDocument(
        userId: user.id!,
        businessProfileId: businessProfileId,
        documentType: documentType.trim(),
        documentUrl: documentUrl.trim(),
        documentNumber: documentNumber?.trim(),
        status: 'pending',
        createdAt: now,
        updatedAt: now,
      ),
    );
  }
}

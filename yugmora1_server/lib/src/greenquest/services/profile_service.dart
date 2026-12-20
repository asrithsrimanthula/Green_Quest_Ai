import 'dart:math';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../../generated/protocol.dart';

/// Manages GreenQuest user profiles linked to Serverpod authentication users.
class ProfileService {
  ProfileService._();

  static final Random _rng = Random.secure();

  /// Returns the authenticated user's ID or throws [GreenQuestException].
  static UuidValue requireAuthUserId(Session session) {
    final authUserId = session.authenticated?.authUserId;
    if (authUserId == null) {
      throw GreenQuestException(
        code: 'unauthenticated',
        message: 'Please sign in to perform this action.',
      );
    }
    return authUserId;
  }

  /// Ensures a [UserProfile] and [UserStreak] exist for [authUserId].
  static Future<UserProfile> ensureProfile(
    Session session,
    UuidValue authUserId,
  ) async {
    final existing = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(authUserId),
    );
    if (existing != null) {
      if (existing.isSuspended) {
        throw GreenQuestException(
          code: 'account_suspended',
          message:
              'Your account is currently suspended. Contact an administrator for assistance.',
        );
      }
      return existing;
    }

    String displayName = 'Eco Challenger';
    String baseUsername = 'eco_${authUserId.uuid.substring(0, 6)}';
    try {
      final authProfile = await AuthServices.instance.userProfiles
          .findUserProfileByUserId(session, authUserId);
      final candidate = authProfile.fullName?.trim();
      final userNameCandidate = authProfile.userName?.trim();
      if (candidate != null && candidate.isNotEmpty) {
        displayName = candidate;
      } else if (userNameCandidate != null && userNameCandidate.isNotEmpty) {
        displayName = userNameCandidate;
      } else if (authProfile.email != null &&
          authProfile.email!.contains('@')) {
        displayName = authProfile.email!.split('@').first;
      }
      final rawHandle =
          (userNameCandidate != null && userNameCandidate.isNotEmpty)
          ? userNameCandidate
          : displayName;
      final sanitized = rawHandle
          .toLowerCase()
          .replaceAll(RegExp(r'[^a-z0-9_]'), '_')
          .replaceAll(RegExp(r'_+'), '_')
          .replaceAll(RegExp(r'^_|_$'), '');
      if (sanitized.length >= 3) {
        baseUsername = sanitized.substring(0, min(sanitized.length, 20));
      }
    } catch (_) {
      // Fall back to safe generated display name and username.
    }

    final uniqueUsername = await _nextUniqueUsername(session, baseUsername);

    // Grant admin role ONLY to the very first registered profile on a fresh DB
    // so platform administration can be exercised securely without backdoors.
    final profileCount = await UserProfile.db.count(session);
    final shouldBeAdmin = profileCount == 0;

    final now = DateTime.now().toUtc();
    final created = await UserProfile.db.insertRow(
      session,
      UserProfile(
        authUserId: authUserId,
        displayName: displayName,
        username: uniqueUsername,
        totalXp: 0,
        level: 1,
        completedCount: 0,
        currentStreak: 0,
        longestStreak: 0,
        isAdmin: shouldBeAdmin,
        isSuspended: false,
        publicAchievementsOptIn: true,
        publicProfileOptIn: true,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await UserStreak.db.insertRow(
      session,
      UserStreak(
        userProfileId: created.id!,
        currentStreak: 0,
        longestStreak: 0,
        streakFreezeCount: 0,
        updatedAt: now,
      ),
    );

    return created;
  }

  /// Ensures the caller is signed in and has administrator privileges.
  static Future<UserProfile> requireAdmin(Session session) async {
    final authUserId = requireAuthUserId(session);
    final profile = await ensureProfile(session, authUserId);
    if (!profile.isAdmin) {
      throw GreenQuestException(
        code: 'forbidden',
        message: 'Administrator privileges are required for this action.',
      );
    }
    return profile;
  }

  static Future<String> _nextUniqueUsername(
    Session session,
    String base,
  ) async {
    final exists = await UserProfile.db.findFirstRow(
      session,
      where: (t) => t.username.equals(base),
    );
    if (exists == null) return base;
    for (var i = 0; i < 10; i++) {
      final candidate = '${base}_${100 + _rng.nextInt(899)}';
      final taken = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.username.equals(candidate),
      );
      if (taken == null) return candidate;
    }
    return '${base}_${DateTime.now().millisecondsSinceEpoch % 100000}';
  }
}

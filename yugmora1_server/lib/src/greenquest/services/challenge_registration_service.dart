import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

/// Persists user registrations ("Apply / Register for Challenge") in PostgreSQL
/// so users explicitly opt in to a challenge before completing it and uploading
/// evidence for verification.
class ChallengeRegistrationService {
  ChallengeRegistrationService._();

  static Future<void> ensureTable(Session session) async {
    await session.db.unsafeExecute('''
      CREATE TABLE IF NOT EXISTS gq_challenge_registration (
        user_profile_id INTEGER NOT NULL,
        challenge_id INTEGER NOT NULL,
        registered_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
        PRIMARY KEY (user_profile_id, challenge_id)
      )
    ''');
  }

  /// Returns all challenge IDs the user has explicitly registered for, plus
  /// any challenge where they already have an existing submission (preserving
  /// access for historical submissions created before registration tracking).
  static Future<Set<int>> listRegisteredChallengeIds(
    Session session,
    int userProfileId,
  ) async {
    await ensureTable(session);

    final rows = await session.db.unsafeQuery(
      '''
      SELECT challenge_id
      FROM gq_challenge_registration
      WHERE user_profile_id = @userProfileId
      ''',
      parameters: QueryParameters.named({'userProfileId': userProfileId}),
    );

    final ids = <int>{};
    for (final row in rows) {
      final val = row.toColumnMap()['challenge_id'];
      if (val is int) ids.add(val);
    }

    final existingSubs = await Submission.db.find(
      session,
      where: (t) => t.userProfileId.equals(userProfileId),
    );
    for (final sub in existingSubs) {
      ids.add(sub.challengeId);
    }

    return ids;
  }

  /// Checks whether [userProfileId] is registered for [challengeId] (or has
  /// previously submitted evidence for it).
  static Future<bool> isRegistered(
    Session session,
    int userProfileId,
    int challengeId,
  ) async {
    await ensureTable(session);

    final rows = await session.db.unsafeQuery(
      '''
      SELECT 1
      FROM gq_challenge_registration
      WHERE user_profile_id = @userProfileId AND challenge_id = @challengeId
      LIMIT 1
      ''',
      parameters: QueryParameters.named({
        'userProfileId': userProfileId,
        'challengeId': challengeId,
      }),
    );
    if (rows.isNotEmpty) return true;

    final priorSub = await Submission.db.findFirstRow(
      session,
      where: (t) =>
          t.userProfileId.equals(userProfileId) &
          t.challengeId.equals(challengeId),
    );
    return priorSub != null;
  }

  /// Registers [userProfileId] for [challengeId] idempotently.
  static Future<void> register(
    Session session,
    int userProfileId,
    int challengeId,
  ) async {
    await ensureTable(session);
    await session.db.unsafeExecute(
      '''
      INSERT INTO gq_challenge_registration (user_profile_id, challenge_id, registered_at)
      VALUES (@userProfileId, @challengeId, @now)
      ON CONFLICT (user_profile_id, challenge_id) DO NOTHING
      ''',
      parameters: QueryParameters.named({
        'userProfileId': userProfileId,
        'challengeId': challengeId,
        'now': DateTime.now().toUtc(),
      }),
    );
  }

  /// Removes a registration if the user has not submitted evidence yet.
  static Future<void> unregister(
    Session session,
    int userProfileId,
    int challengeId,
  ) async {
    await ensureTable(session);

    final priorSub = await Submission.db.findFirstRow(
      session,
      where: (t) =>
          t.userProfileId.equals(userProfileId) &
          t.challengeId.equals(challengeId),
    );
    if (priorSub != null) {
      throw GreenQuestException(
        code: 'already_submitted',
        message:
            'Cannot withdraw after submitting evidence for this challenge.',
      );
    }

    await session.db.unsafeExecute(
      '''
      DELETE FROM gq_challenge_registration
      WHERE user_profile_id = @userProfileId AND challenge_id = @challengeId
      ''',
      parameters: QueryParameters.named({
        'userProfileId': userProfileId,
        'challengeId': challengeId,
      }),
    );
  }
}

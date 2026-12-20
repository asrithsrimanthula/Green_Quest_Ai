/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yugmora1_client/src/protocol/protocol.dart' as _iba09wnt;
import '../../greenquest/models/ai_verification_result.dart' as _ir9e0md0;
import '../../greenquest/models/badge.dart' as _ih6ecar6;
import '../../greenquest/models/submission.dart' as _ijnaqze8;

abstract class SubmissionResultDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SubmissionResultDto._({
    required this.submission,
    this.verification,
    int? xpAwardedNow,
    int? newTotalXp,
    int? newLevel,
    int? newStreak,
    required this.unlockedBadges,
    required this.message,
  }) : xpAwardedNow = xpAwardedNow ?? 0,
       newTotalXp = newTotalXp ?? 0,
       newLevel = newLevel ?? 1,
       newStreak = newStreak ?? 0;

  factory SubmissionResultDto({
    required _ijnaqze8.Submission submission,
    _ir9e0md0.AIVerificationResult? verification,
    int? xpAwardedNow,
    int? newTotalXp,
    int? newLevel,
    int? newStreak,
    required List<_ih6ecar6.Badge> unlockedBadges,
    required String message,
  }) = _SubmissionResultDtoImpl;

  factory SubmissionResultDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubmissionResultDto(
      submission: _iba09wnt.Protocol().deserialize<_ijnaqze8.Submission>(
        jsonSerialization['submission'],
      ),
      verification: jsonSerialization['verification'] == null
          ? null
          : _iba09wnt.Protocol().deserialize<_ir9e0md0.AIVerificationResult>(
              jsonSerialization['verification'],
            ),
      xpAwardedNow: jsonSerialization['xpAwardedNow'] as int?,
      newTotalXp: jsonSerialization['newTotalXp'] as int?,
      newLevel: jsonSerialization['newLevel'] as int?,
      newStreak: jsonSerialization['newStreak'] as int?,
      unlockedBadges: _iba09wnt.Protocol().deserialize<List<_ih6ecar6.Badge>>(
        jsonSerialization['unlockedBadges'],
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  _ijnaqze8.Submission submission;

  _ir9e0md0.AIVerificationResult? verification;

  int xpAwardedNow;

  int newTotalXp;

  int newLevel;

  int newStreak;

  List<_ih6ecar6.Badge> unlockedBadges;

  String message;

  /// Returns a shallow copy of this [SubmissionResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SubmissionResultDto copyWith({
    _ijnaqze8.Submission? submission,
    _ir9e0md0.AIVerificationResult? verification =
        const _UndefinedSubmissionResultDto$verification(),
    int? xpAwardedNow,
    int? newTotalXp,
    int? newLevel,
    int? newStreak,
    List<_ih6ecar6.Badge>? unlockedBadges,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubmissionResultDto',
      'submission': submission.toJson(),
      if (verification != null) 'verification': verification?.toJson(),
      'xpAwardedNow': xpAwardedNow,
      'newTotalXp': newTotalXp,
      'newLevel': newLevel,
      'newStreak': newStreak,
      'unlockedBadges': unlockedBadges.toJson(valueToJson: (v) => v.toJson()),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubmissionResultDto',
      'submission': submission.toJsonForProtocol(),
      if (verification != null)
        'verification': verification?.toJsonForProtocol(),
      'xpAwardedNow': xpAwardedNow,
      'newTotalXp': newTotalXp,
      'newLevel': newLevel,
      'newStreak': newStreak,
      'unlockedBadges': unlockedBadges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedSubmissionResultDto$verification extends _isc.UndefinedSentinel
    implements _ir9e0md0.AIVerificationResult {
  const _UndefinedSubmissionResultDto$verification();
}

class _SubmissionResultDtoImpl extends SubmissionResultDto {
  _SubmissionResultDtoImpl({
    required _ijnaqze8.Submission submission,
    _ir9e0md0.AIVerificationResult? verification,
    int? xpAwardedNow,
    int? newTotalXp,
    int? newLevel,
    int? newStreak,
    required List<_ih6ecar6.Badge> unlockedBadges,
    required String message,
  }) : super._(
         submission: submission,
         verification: verification,
         xpAwardedNow: xpAwardedNow,
         newTotalXp: newTotalXp,
         newLevel: newLevel,
         newStreak: newStreak,
         unlockedBadges: unlockedBadges,
         message: message,
       );

  /// Returns a shallow copy of this [SubmissionResultDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SubmissionResultDto copyWith({
    _ijnaqze8.Submission? submission,
    _ir9e0md0.AIVerificationResult? verification =
        const _UndefinedSubmissionResultDto$verification(),
    int? xpAwardedNow,
    int? newTotalXp,
    int? newLevel,
    int? newStreak,
    List<_ih6ecar6.Badge>? unlockedBadges,
    String? message,
  }) {
    return SubmissionResultDto(
      submission: submission ?? this.submission.copyWith(),
      verification: verification is _isc.UndefinedSentinel
          ? this.verification?.copyWith()
          : verification,
      xpAwardedNow: xpAwardedNow ?? this.xpAwardedNow,
      newTotalXp: newTotalXp ?? this.newTotalXp,
      newLevel: newLevel ?? this.newLevel,
      newStreak: newStreak ?? this.newStreak,
      unlockedBadges:
          unlockedBadges ??
          this.unlockedBadges.map((e0) => e0.copyWith()).toList(),
      message: message ?? this.message,
    );
  }
}

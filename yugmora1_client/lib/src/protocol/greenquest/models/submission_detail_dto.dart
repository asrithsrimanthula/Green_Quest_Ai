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
import '../../greenquest/models/challenge_difficulty.dart' as _ilhoa8kd;
import '../../greenquest/models/submission.dart' as _ijnaqze8;

abstract class SubmissionDetailDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SubmissionDetailDto._({
    required this.submission,
    required this.challengeTitle,
    required this.challengeDifficulty,
    required this.challengeCategory,
    required this.challengeXp,
    required this.userDisplayName,
    required this.userUsername,
    this.verification,
  });

  factory SubmissionDetailDto({
    required _ijnaqze8.Submission submission,
    required String challengeTitle,
    required _ilhoa8kd.ChallengeDifficulty challengeDifficulty,
    required String challengeCategory,
    required int challengeXp,
    required String userDisplayName,
    required String userUsername,
    _ir9e0md0.AIVerificationResult? verification,
  }) = _SubmissionDetailDtoImpl;

  factory SubmissionDetailDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubmissionDetailDto(
      submission: _iba09wnt.Protocol().deserialize<_ijnaqze8.Submission>(
        jsonSerialization['submission'],
      ),
      challengeTitle: jsonSerialization['challengeTitle'] as String,
      challengeDifficulty: _ilhoa8kd.ChallengeDifficulty.fromJson(
        (jsonSerialization['challengeDifficulty'] as String),
      ),
      challengeCategory: jsonSerialization['challengeCategory'] as String,
      challengeXp: jsonSerialization['challengeXp'] as int,
      userDisplayName: jsonSerialization['userDisplayName'] as String,
      userUsername: jsonSerialization['userUsername'] as String,
      verification: jsonSerialization['verification'] == null
          ? null
          : _iba09wnt.Protocol().deserialize<_ir9e0md0.AIVerificationResult>(
              jsonSerialization['verification'],
            ),
    );
  }

  _ijnaqze8.Submission submission;

  String challengeTitle;

  _ilhoa8kd.ChallengeDifficulty challengeDifficulty;

  String challengeCategory;

  int challengeXp;

  String userDisplayName;

  String userUsername;

  _ir9e0md0.AIVerificationResult? verification;

  /// Returns a shallow copy of this [SubmissionDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SubmissionDetailDto copyWith({
    _ijnaqze8.Submission? submission,
    String? challengeTitle,
    _ilhoa8kd.ChallengeDifficulty? challengeDifficulty,
    String? challengeCategory,
    int? challengeXp,
    String? userDisplayName,
    String? userUsername,
    _ir9e0md0.AIVerificationResult? verification =
        const _UndefinedSubmissionDetailDto$verification(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubmissionDetailDto',
      'submission': submission.toJson(),
      'challengeTitle': challengeTitle,
      'challengeDifficulty': challengeDifficulty.toJson(),
      'challengeCategory': challengeCategory,
      'challengeXp': challengeXp,
      'userDisplayName': userDisplayName,
      'userUsername': userUsername,
      if (verification != null) 'verification': verification?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubmissionDetailDto',
      'submission': submission.toJsonForProtocol(),
      'challengeTitle': challengeTitle,
      'challengeDifficulty': challengeDifficulty.toJson(),
      'challengeCategory': challengeCategory,
      'challengeXp': challengeXp,
      'userDisplayName': userDisplayName,
      'userUsername': userUsername,
      if (verification != null)
        'verification': verification?.toJsonForProtocol(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedSubmissionDetailDto$verification extends _isc.UndefinedSentinel
    implements _ir9e0md0.AIVerificationResult {
  const _UndefinedSubmissionDetailDto$verification();
}

class _SubmissionDetailDtoImpl extends SubmissionDetailDto {
  _SubmissionDetailDtoImpl({
    required _ijnaqze8.Submission submission,
    required String challengeTitle,
    required _ilhoa8kd.ChallengeDifficulty challengeDifficulty,
    required String challengeCategory,
    required int challengeXp,
    required String userDisplayName,
    required String userUsername,
    _ir9e0md0.AIVerificationResult? verification,
  }) : super._(
         submission: submission,
         challengeTitle: challengeTitle,
         challengeDifficulty: challengeDifficulty,
         challengeCategory: challengeCategory,
         challengeXp: challengeXp,
         userDisplayName: userDisplayName,
         userUsername: userUsername,
         verification: verification,
       );

  /// Returns a shallow copy of this [SubmissionDetailDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SubmissionDetailDto copyWith({
    _ijnaqze8.Submission? submission,
    String? challengeTitle,
    _ilhoa8kd.ChallengeDifficulty? challengeDifficulty,
    String? challengeCategory,
    int? challengeXp,
    String? userDisplayName,
    String? userUsername,
    _ir9e0md0.AIVerificationResult? verification =
        const _UndefinedSubmissionDetailDto$verification(),
  }) {
    return SubmissionDetailDto(
      submission: submission ?? this.submission.copyWith(),
      challengeTitle: challengeTitle ?? this.challengeTitle,
      challengeDifficulty: challengeDifficulty ?? this.challengeDifficulty,
      challengeCategory: challengeCategory ?? this.challengeCategory,
      challengeXp: challengeXp ?? this.challengeXp,
      userDisplayName: userDisplayName ?? this.userDisplayName,
      userUsername: userUsername ?? this.userUsername,
      verification: verification is _isc.UndefinedSentinel
          ? this.verification?.copyWith()
          : verification,
    );
  }
}

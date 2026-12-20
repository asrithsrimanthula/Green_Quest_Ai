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
import '../../greenquest/models/challenge.dart' as _ium3s6a3;
import '../../greenquest/models/submission_status.dart' as _i8b1kjbq;

abstract class ChallengeWithStatusDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChallengeWithStatusDto._({
    required this.challenge,
    this.userStatus,
    bool? userCompleted,
    int? userAttempts,
  }) : userCompleted = userCompleted ?? false,
       userAttempts = userAttempts ?? 0;

  factory ChallengeWithStatusDto({
    required _ium3s6a3.Challenge challenge,
    _i8b1kjbq.SubmissionStatus? userStatus,
    bool? userCompleted,
    int? userAttempts,
  }) = _ChallengeWithStatusDtoImpl;

  factory ChallengeWithStatusDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return ChallengeWithStatusDto(
      challenge: _iba09wnt.Protocol().deserialize<_ium3s6a3.Challenge>(
        jsonSerialization['challenge'],
      ),
      userStatus: jsonSerialization['userStatus'] == null
          ? null
          : _i8b1kjbq.SubmissionStatus.fromJson(
              (jsonSerialization['userStatus'] as String),
            ),
      userCompleted: jsonSerialization['userCompleted'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['userCompleted']),
      userAttempts: jsonSerialization['userAttempts'] as int?,
    );
  }

  _ium3s6a3.Challenge challenge;

  _i8b1kjbq.SubmissionStatus? userStatus;

  bool userCompleted;

  int userAttempts;

  /// Returns a shallow copy of this [ChallengeWithStatusDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChallengeWithStatusDto copyWith({
    _ium3s6a3.Challenge? challenge,
    _i8b1kjbq.SubmissionStatus? userStatus,
    bool? userCompleted,
    int? userAttempts,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChallengeWithStatusDto',
      'challenge': challenge.toJson(),
      if (userStatus != null) 'userStatus': userStatus?.toJson(),
      'userCompleted': userCompleted,
      'userAttempts': userAttempts,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChallengeWithStatusDto',
      'challenge': challenge.toJsonForProtocol(),
      if (userStatus != null) 'userStatus': userStatus?.toJson(),
      'userCompleted': userCompleted,
      'userAttempts': userAttempts,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeWithStatusDtoImpl extends ChallengeWithStatusDto {
  _ChallengeWithStatusDtoImpl({
    required _ium3s6a3.Challenge challenge,
    _i8b1kjbq.SubmissionStatus? userStatus,
    bool? userCompleted,
    int? userAttempts,
  }) : super._(
         challenge: challenge,
         userStatus: userStatus,
         userCompleted: userCompleted,
         userAttempts: userAttempts,
       );

  /// Returns a shallow copy of this [ChallengeWithStatusDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChallengeWithStatusDto copyWith({
    _ium3s6a3.Challenge? challenge,
    Object? userStatus = _Undefined,
    bool? userCompleted,
    int? userAttempts,
  }) {
    return ChallengeWithStatusDto(
      challenge: challenge ?? this.challenge.copyWith(),
      userStatus: userStatus is _i8b1kjbq.SubmissionStatus?
          ? userStatus
          : this.userStatus,
      userCompleted: userCompleted ?? this.userCompleted,
      userAttempts: userAttempts ?? this.userAttempts,
    );
  }
}

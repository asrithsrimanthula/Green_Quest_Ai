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

abstract class LeaderboardRowDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LeaderboardRowDto._({
    required this.rank,
    required this.userProfileId,
    required this.displayName,
    required this.username,
    this.college,
    this.avatarUrl,
    required this.level,
    required this.xp,
    required this.completedCount,
    bool? isCurrentUser,
  }) : isCurrentUser = isCurrentUser ?? false;

  factory LeaderboardRowDto({
    required int rank,
    required int userProfileId,
    required String displayName,
    required String username,
    String? college,
    String? avatarUrl,
    required int level,
    required int xp,
    required int completedCount,
    bool? isCurrentUser,
  }) = _LeaderboardRowDtoImpl;

  factory LeaderboardRowDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardRowDto(
      rank: jsonSerialization['rank'] as int,
      userProfileId: jsonSerialization['userProfileId'] as int,
      displayName: jsonSerialization['displayName'] as String,
      username: jsonSerialization['username'] as String,
      college: jsonSerialization['college'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      level: jsonSerialization['level'] as int,
      xp: jsonSerialization['xp'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      isCurrentUser: jsonSerialization['isCurrentUser'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isCurrentUser']),
    );
  }

  int rank;

  int userProfileId;

  String displayName;

  String username;

  String? college;

  String? avatarUrl;

  int level;

  int xp;

  int completedCount;

  bool isCurrentUser;

  /// Returns a shallow copy of this [LeaderboardRowDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LeaderboardRowDto copyWith({
    int? rank,
    int? userProfileId,
    String? displayName,
    String? username,
    String? college,
    String? avatarUrl,
    int? level,
    int? xp,
    int? completedCount,
    bool? isCurrentUser,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardRowDto',
      'rank': rank,
      'userProfileId': userProfileId,
      'displayName': displayName,
      'username': username,
      if (college != null) 'college': college,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'level': level,
      'xp': xp,
      'completedCount': completedCount,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardRowDto',
      'rank': rank,
      'userProfileId': userProfileId,
      'displayName': displayName,
      'username': username,
      if (college != null) 'college': college,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'level': level,
      'xp': xp,
      'completedCount': completedCount,
      'isCurrentUser': isCurrentUser,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LeaderboardRowDtoImpl extends LeaderboardRowDto {
  _LeaderboardRowDtoImpl({
    required int rank,
    required int userProfileId,
    required String displayName,
    required String username,
    String? college,
    String? avatarUrl,
    required int level,
    required int xp,
    required int completedCount,
    bool? isCurrentUser,
  }) : super._(
         rank: rank,
         userProfileId: userProfileId,
         displayName: displayName,
         username: username,
         college: college,
         avatarUrl: avatarUrl,
         level: level,
         xp: xp,
         completedCount: completedCount,
         isCurrentUser: isCurrentUser,
       );

  /// Returns a shallow copy of this [LeaderboardRowDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LeaderboardRowDto copyWith({
    int? rank,
    int? userProfileId,
    String? displayName,
    String? username,
    Object? college = _Undefined,
    Object? avatarUrl = _Undefined,
    int? level,
    int? xp,
    int? completedCount,
    bool? isCurrentUser,
  }) {
    return LeaderboardRowDto(
      rank: rank ?? this.rank,
      userProfileId: userProfileId ?? this.userProfileId,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      college: college is String? ? college : this.college,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      level: level ?? this.level,
      xp: xp ?? this.xp,
      completedCount: completedCount ?? this.completedCount,
      isCurrentUser: isCurrentUser ?? this.isCurrentUser,
    );
  }
}

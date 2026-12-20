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
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:yugmora1_client/src/protocol/protocol.dart' as _iba09wnt;

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    this.id,
    required this.authUserId,
    this.authUser,
    required this.displayName,
    required this.username,
    this.bio,
    this.college,
    this.community,
    this.avatarUrl,
    int? totalXp,
    int? level,
    int? completedCount,
    int? currentStreak,
    int? longestStreak,
    this.lastActivityDate,
    bool? isAdmin,
    bool? isSuspended,
    bool? publicAchievementsOptIn,
    bool? publicProfileOptIn,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : totalXp = totalXp ?? 0,
       level = level ?? 1,
       completedCount = completedCount ?? 0,
       currentStreak = currentStreak ?? 0,
       longestStreak = longestStreak ?? 0,
       isAdmin = isAdmin ?? false,
       isSuspended = isSuspended ?? false,
       publicAchievementsOptIn = publicAchievementsOptIn ?? true,
       publicProfileOptIn = publicProfileOptIn ?? true,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory UserProfile({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String displayName,
    required String username,
    String? bio,
    String? college,
    String? community,
    String? avatarUrl,
    int? totalXp,
    int? level,
    int? completedCount,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActivityDate,
    bool? isAdmin,
    bool? isSuspended,
    bool? publicAchievementsOptIn,
    bool? publicProfileOptIn,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      authUser: jsonSerialization['authUser'] == null
          ? null
          : _iba09wnt.Protocol().deserialize<_iacc.AuthUser>(
              jsonSerialization['authUser'],
            ),
      displayName: jsonSerialization['displayName'] as String,
      username: jsonSerialization['username'] as String,
      bio: jsonSerialization['bio'] as String?,
      college: jsonSerialization['college'] as String?,
      community: jsonSerialization['community'] as String?,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      totalXp: jsonSerialization['totalXp'] as int?,
      level: jsonSerialization['level'] as int?,
      completedCount: jsonSerialization['completedCount'] as int?,
      currentStreak: jsonSerialization['currentStreak'] as int?,
      longestStreak: jsonSerialization['longestStreak'] as int?,
      lastActivityDate: jsonSerialization['lastActivityDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastActivityDate'],
            ),
      isAdmin: jsonSerialization['isAdmin'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isAdmin']),
      isSuspended: jsonSerialization['isSuspended'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSuspended']),
      publicAchievementsOptIn:
          jsonSerialization['publicAchievementsOptIn'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['publicAchievementsOptIn'],
            ),
      publicProfileOptIn: jsonSerialization['publicProfileOptIn'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['publicProfileOptIn'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  /// The Serverpod auth user this profile belongs to
  _iacc.AuthUser? authUser;

  String displayName;

  String username;

  String? bio;

  String? college;

  String? community;

  String? avatarUrl;

  int totalXp;

  int level;

  int completedCount;

  int currentStreak;

  int longestStreak;

  DateTime? lastActivityDate;

  bool isAdmin;

  bool isSuspended;

  bool publicAchievementsOptIn;

  bool publicProfileOptIn;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserProfile$authUser(),
    String? displayName,
    String? username,
    String? bio,
    String? college,
    String? community,
    String? avatarUrl,
    int? totalXp,
    int? level,
    int? completedCount,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActivityDate = const _isc.$UndefinedDateTime(),
    bool? isAdmin,
    bool? isSuspended,
    bool? publicAchievementsOptIn,
    bool? publicProfileOptIn,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'displayName': displayName,
      'username': username,
      if (bio != null) 'bio': bio,
      if (college != null) 'college': college,
      if (community != null) 'community': community,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'totalXp': totalXp,
      'level': level,
      'completedCount': completedCount,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      if (lastActivityDate != null)
        'lastActivityDate': lastActivityDate?.toJson(),
      'isAdmin': isAdmin,
      'isSuspended': isSuspended,
      'publicAchievementsOptIn': publicAchievementsOptIn,
      'publicProfileOptIn': publicProfileOptIn,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      if (authUser != null) 'authUser': authUser?.toJson(),
      'displayName': displayName,
      'username': username,
      if (bio != null) 'bio': bio,
      if (college != null) 'college': college,
      if (community != null) 'community': community,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'totalXp': totalXp,
      'level': level,
      'completedCount': completedCount,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      if (lastActivityDate != null)
        'lastActivityDate': lastActivityDate?.toJson(),
      'isAdmin': isAdmin,
      'isSuspended': isSuspended,
      'publicAchievementsOptIn': publicAchievementsOptIn,
      'publicProfileOptIn': publicProfileOptIn,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UndefinedUserProfile$authUser extends _isc.UndefinedSentinel
    implements _iacc.AuthUser {
  const _UndefinedUserProfile$authUser();
}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    int? id,
    required _isc.UuidValue authUserId,
    _iacc.AuthUser? authUser,
    required String displayName,
    required String username,
    String? bio,
    String? college,
    String? community,
    String? avatarUrl,
    int? totalXp,
    int? level,
    int? completedCount,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActivityDate,
    bool? isAdmin,
    bool? isSuspended,
    bool? publicAchievementsOptIn,
    bool? publicProfileOptIn,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         authUser: authUser,
         displayName: displayName,
         username: username,
         bio: bio,
         college: college,
         community: community,
         avatarUrl: avatarUrl,
         totalXp: totalXp,
         level: level,
         completedCount: completedCount,
         currentStreak: currentStreak,
         longestStreak: longestStreak,
         lastActivityDate: lastActivityDate,
         isAdmin: isAdmin,
         isSuspended: isSuspended,
         publicAchievementsOptIn: publicAchievementsOptIn,
         publicProfileOptIn: publicProfileOptIn,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    _iacc.AuthUser? authUser = const _UndefinedUserProfile$authUser(),
    String? displayName,
    String? username,
    Object? bio = _Undefined,
    Object? college = _Undefined,
    Object? community = _Undefined,
    Object? avatarUrl = _Undefined,
    int? totalXp,
    int? level,
    int? completedCount,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastActivityDate = const _isc.$UndefinedDateTime(),
    bool? isAdmin,
    bool? isSuspended,
    bool? publicAchievementsOptIn,
    bool? publicProfileOptIn,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserProfile(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      authUser: authUser is _isc.UndefinedSentinel
          ? this.authUser?.copyWith()
          : authUser,
      displayName: displayName ?? this.displayName,
      username: username ?? this.username,
      bio: bio is String? ? bio : this.bio,
      college: college is String? ? college : this.college,
      community: community is String? ? community : this.community,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      totalXp: totalXp ?? this.totalXp,
      level: level ?? this.level,
      completedCount: completedCount ?? this.completedCount,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastActivityDate: lastActivityDate is _isc.UndefinedSentinel
          ? this.lastActivityDate
          : lastActivityDate,
      isAdmin: isAdmin ?? this.isAdmin,
      isSuspended: isSuspended ?? this.isSuspended,
      publicAchievementsOptIn:
          publicAchievementsOptIn ?? this.publicAchievementsOptIn,
      publicProfileOptIn: publicProfileOptIn ?? this.publicProfileOptIn,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

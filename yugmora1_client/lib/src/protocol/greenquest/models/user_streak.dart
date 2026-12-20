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

abstract class UserStreak
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserStreak._({
    this.id,
    required this.userProfileId,
    int? currentStreak,
    int? longestStreak,
    this.lastQualifiedDate,
    int? streakFreezeCount,
    DateTime? updatedAt,
  }) : currentStreak = currentStreak ?? 0,
       longestStreak = longestStreak ?? 0,
       streakFreezeCount = streakFreezeCount ?? 0,
       updatedAt = updatedAt ?? DateTime.now();

  factory UserStreak({
    int? id,
    required int userProfileId,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastQualifiedDate,
    int? streakFreezeCount,
    DateTime? updatedAt,
  }) = _UserStreakImpl;

  factory UserStreak.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserStreak(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      currentStreak: jsonSerialization['currentStreak'] as int?,
      longestStreak: jsonSerialization['longestStreak'] as int?,
      lastQualifiedDate: jsonSerialization['lastQualifiedDate'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['lastQualifiedDate'],
            ),
      streakFreezeCount: jsonSerialization['streakFreezeCount'] as int?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userProfileId;

  int currentStreak;

  int longestStreak;

  DateTime? lastQualifiedDate;

  int streakFreezeCount;

  DateTime updatedAt;

  /// Returns a shallow copy of this [UserStreak]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserStreak copyWith({
    int? id,
    int? userProfileId,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastQualifiedDate = const _isc.$UndefinedDateTime(),
    int? streakFreezeCount,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserStreak',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      if (lastQualifiedDate != null)
        'lastQualifiedDate': lastQualifiedDate?.toJson(),
      'streakFreezeCount': streakFreezeCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserStreak',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'currentStreak': currentStreak,
      'longestStreak': longestStreak,
      if (lastQualifiedDate != null)
        'lastQualifiedDate': lastQualifiedDate?.toJson(),
      'streakFreezeCount': streakFreezeCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserStreakImpl extends UserStreak {
  _UserStreakImpl({
    int? id,
    required int userProfileId,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastQualifiedDate,
    int? streakFreezeCount,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         currentStreak: currentStreak,
         longestStreak: longestStreak,
         lastQualifiedDate: lastQualifiedDate,
         streakFreezeCount: streakFreezeCount,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [UserStreak]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserStreak copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    int? currentStreak,
    int? longestStreak,
    DateTime? lastQualifiedDate = const _isc.$UndefinedDateTime(),
    int? streakFreezeCount,
    DateTime? updatedAt,
  }) {
    return UserStreak(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      currentStreak: currentStreak ?? this.currentStreak,
      longestStreak: longestStreak ?? this.longestStreak,
      lastQualifiedDate: lastQualifiedDate is _isc.UndefinedSentinel
          ? this.lastQualifiedDate
          : lastQualifiedDate,
      streakFreezeCount: streakFreezeCount ?? this.streakFreezeCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

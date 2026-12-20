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

abstract class UserBadge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserBadge._({
    this.id,
    required this.authUserId,
    required this.userProfileId,
    required this.badgeId,
    DateTime? earnedAt,
  }) : earnedAt = earnedAt ?? DateTime.now();

  factory UserBadge({
    int? id,
    required _isc.UuidValue authUserId,
    required int userProfileId,
    required int badgeId,
    DateTime? earnedAt,
  }) = _UserBadgeImpl;

  factory UserBadge.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserBadge(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      badgeId: jsonSerialization['badgeId'] as int,
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  int userProfileId;

  int badgeId;

  DateTime earnedAt;

  /// Returns a shallow copy of this [UserBadge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserBadge copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    int? userProfileId,
    int? badgeId,
    DateTime? earnedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserBadge',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'userProfileId': userProfileId,
      'badgeId': badgeId,
      'earnedAt': earnedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserBadge',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'userProfileId': userProfileId,
      'badgeId': badgeId,
      'earnedAt': earnedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserBadgeImpl extends UserBadge {
  _UserBadgeImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required int userProfileId,
    required int badgeId,
    DateTime? earnedAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         userProfileId: userProfileId,
         badgeId: badgeId,
         earnedAt: earnedAt,
       );

  /// Returns a shallow copy of this [UserBadge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserBadge copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    int? userProfileId,
    int? badgeId,
    DateTime? earnedAt,
  }) {
    return UserBadge(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      userProfileId: userProfileId ?? this.userProfileId,
      badgeId: badgeId ?? this.badgeId,
      earnedAt: earnedAt ?? this.earnedAt,
    );
  }
}

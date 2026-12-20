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
import '../../greenquest/models/admin_action_type.dart' as _ieetkefj;

abstract class AdminReview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminReview._({
    this.id,
    required this.adminAuthUserId,
    required this.adminDisplayName,
    required this.actionType,
    required this.targetType,
    required this.targetId,
    required this.reason,
    this.previousValue,
    this.newValue,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AdminReview({
    int? id,
    required _isc.UuidValue adminAuthUserId,
    required String adminDisplayName,
    required _ieetkefj.AdminActionType actionType,
    required String targetType,
    required String targetId,
    required String reason,
    String? previousValue,
    String? newValue,
    DateTime? createdAt,
  }) = _AdminReviewImpl;

  factory AdminReview.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminReview(
      id: jsonSerialization['id'] as int?,
      adminAuthUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['adminAuthUserId'],
      ),
      adminDisplayName: jsonSerialization['adminDisplayName'] as String,
      actionType: _ieetkefj.AdminActionType.fromJson(
        (jsonSerialization['actionType'] as String),
      ),
      targetType: jsonSerialization['targetType'] as String,
      targetId: jsonSerialization['targetId'] as String,
      reason: jsonSerialization['reason'] as String,
      previousValue: jsonSerialization['previousValue'] as String?,
      newValue: jsonSerialization['newValue'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue adminAuthUserId;

  String adminDisplayName;

  _ieetkefj.AdminActionType actionType;

  String targetType;

  String targetId;

  String reason;

  String? previousValue;

  String? newValue;

  DateTime createdAt;

  /// Returns a shallow copy of this [AdminReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminReview copyWith({
    int? id,
    _isc.UuidValue? adminAuthUserId,
    String? adminDisplayName,
    _ieetkefj.AdminActionType? actionType,
    String? targetType,
    String? targetId,
    String? reason,
    String? previousValue,
    String? newValue,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminReview',
      if (id != null) 'id': id,
      'adminAuthUserId': adminAuthUserId.toJson(),
      'adminDisplayName': adminDisplayName,
      'actionType': actionType.toJson(),
      'targetType': targetType,
      'targetId': targetId,
      'reason': reason,
      if (previousValue != null) 'previousValue': previousValue,
      if (newValue != null) 'newValue': newValue,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminReview',
      if (id != null) 'id': id,
      'adminAuthUserId': adminAuthUserId.toJson(),
      'adminDisplayName': adminDisplayName,
      'actionType': actionType.toJson(),
      'targetType': targetType,
      'targetId': targetId,
      'reason': reason,
      if (previousValue != null) 'previousValue': previousValue,
      if (newValue != null) 'newValue': newValue,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminReviewImpl extends AdminReview {
  _AdminReviewImpl({
    int? id,
    required _isc.UuidValue adminAuthUserId,
    required String adminDisplayName,
    required _ieetkefj.AdminActionType actionType,
    required String targetType,
    required String targetId,
    required String reason,
    String? previousValue,
    String? newValue,
    DateTime? createdAt,
  }) : super._(
         id: id,
         adminAuthUserId: adminAuthUserId,
         adminDisplayName: adminDisplayName,
         actionType: actionType,
         targetType: targetType,
         targetId: targetId,
         reason: reason,
         previousValue: previousValue,
         newValue: newValue,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AdminReview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminReview copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? adminAuthUserId,
    String? adminDisplayName,
    _ieetkefj.AdminActionType? actionType,
    String? targetType,
    String? targetId,
    String? reason,
    Object? previousValue = _Undefined,
    Object? newValue = _Undefined,
    DateTime? createdAt,
  }) {
    return AdminReview(
      id: id is int? ? id : this.id,
      adminAuthUserId: adminAuthUserId ?? this.adminAuthUserId,
      adminDisplayName: adminDisplayName ?? this.adminDisplayName,
      actionType: actionType ?? this.actionType,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      reason: reason ?? this.reason,
      previousValue: previousValue is String?
          ? previousValue
          : this.previousValue,
      newValue: newValue is String? ? newValue : this.newValue,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

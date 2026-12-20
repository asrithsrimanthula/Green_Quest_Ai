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

abstract class XPTransaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  XPTransaction._({
    this.id,
    required this.authUserId,
    required this.userProfileId,
    this.submissionId,
    required this.amount,
    required this.reason,
    required this.transactionKey,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory XPTransaction({
    int? id,
    required _isc.UuidValue authUserId,
    required int userProfileId,
    int? submissionId,
    required int amount,
    required String reason,
    required String transactionKey,
    DateTime? createdAt,
  }) = _XPTransactionImpl;

  factory XPTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return XPTransaction(
      id: jsonSerialization['id'] as int?,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      submissionId: jsonSerialization['submissionId'] as int?,
      amount: jsonSerialization['amount'] as int,
      reason: jsonSerialization['reason'] as String,
      transactionKey: jsonSerialization['transactionKey'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

  int userProfileId;

  int? submissionId;

  int amount;

  String reason;

  String transactionKey;

  DateTime createdAt;

  /// Returns a shallow copy of this [XPTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  XPTransaction copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    int? userProfileId,
    int? submissionId,
    int? amount,
    String? reason,
    String? transactionKey,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'XPTransaction',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'userProfileId': userProfileId,
      if (submissionId != null) 'submissionId': submissionId,
      'amount': amount,
      'reason': reason,
      'transactionKey': transactionKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'XPTransaction',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'userProfileId': userProfileId,
      if (submissionId != null) 'submissionId': submissionId,
      'amount': amount,
      'reason': reason,
      'transactionKey': transactionKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _XPTransactionImpl extends XPTransaction {
  _XPTransactionImpl({
    int? id,
    required _isc.UuidValue authUserId,
    required int userProfileId,
    int? submissionId,
    required int amount,
    required String reason,
    required String transactionKey,
    DateTime? createdAt,
  }) : super._(
         id: id,
         authUserId: authUserId,
         userProfileId: userProfileId,
         submissionId: submissionId,
         amount: amount,
         reason: reason,
         transactionKey: transactionKey,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [XPTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  XPTransaction copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    int? userProfileId,
    Object? submissionId = _Undefined,
    int? amount,
    String? reason,
    String? transactionKey,
    DateTime? createdAt,
  }) {
    return XPTransaction(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      userProfileId: userProfileId ?? this.userProfileId,
      submissionId: submissionId is int? ? submissionId : this.submissionId,
      amount: amount ?? this.amount,
      reason: reason ?? this.reason,
      transactionKey: transactionKey ?? this.transactionKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

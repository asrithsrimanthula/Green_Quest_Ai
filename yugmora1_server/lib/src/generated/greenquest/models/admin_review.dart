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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;
import '../../greenquest/models/admin_action_type.dart' as _ieetkefj;

abstract class AdminReview
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue adminAuthUserId,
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
      adminAuthUserId: _is.UuidValueJsonExtension.fromJson(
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
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = AdminReviewTable();

  static const db = AdminReviewRepository._();

  @override
  int? id;

  _is.UuidValue adminAuthUserId;

  String adminDisplayName;

  _ieetkefj.AdminActionType actionType;

  String targetType;

  String targetId;

  String reason;

  String? previousValue;

  String? newValue;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AdminReview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AdminReview copyWith({
    int? id,
    _is.UuidValue? adminAuthUserId,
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

  static AdminReviewInclude include() {
    return AdminReviewInclude._();
  }

  static AdminReviewIncludeList includeList({
    _is.WhereExpressionBuilder<AdminReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    AdminReviewInclude? include,
  }) {
    return AdminReviewIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AdminReviewImpl extends AdminReview {
  _AdminReviewImpl({
    int? id,
    required _is.UuidValue adminAuthUserId,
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
  @_is.useResult
  @override
  AdminReview copyWith({
    Object? id = _Undefined,
    _is.UuidValue? adminAuthUserId,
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

class AdminReviewUpdateTable extends _is.UpdateTable<AdminReviewTable> {
  AdminReviewUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> adminAuthUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.adminAuthUserId,
    value,
  );

  _is.ColumnValue<String, String> adminDisplayName(String value) =>
      _is.ColumnValue(
        table.adminDisplayName,
        value,
      );

  _is.ColumnValue<_ieetkefj.AdminActionType, _ieetkefj.AdminActionType>
  actionType(_ieetkefj.AdminActionType value) => _is.ColumnValue(
    table.actionType,
    value,
  );

  _is.ColumnValue<String, String> targetType(String value) => _is.ColumnValue(
    table.targetType,
    value,
  );

  _is.ColumnValue<String, String> targetId(String value) => _is.ColumnValue(
    table.targetId,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> previousValue(String? value) =>
      _is.ColumnValue(
        table.previousValue,
        value,
      );

  _is.ColumnValue<String, String> newValue(String? value) => _is.ColumnValue(
    table.newValue,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class AdminReviewTable extends _is.Table<int?> {
  AdminReviewTable({super.tableRelation}) : super(tableName: 'admin_review') {
    updateTable = AdminReviewUpdateTable(this);
    adminAuthUserId = _is.ColumnUuid(
      'adminAuthUserId',
      this,
    );
    adminDisplayName = _is.ColumnString(
      'adminDisplayName',
      this,
    );
    actionType = _is.ColumnEnum(
      'actionType',
      this,
      _is.EnumSerialization.byName,
    );
    targetType = _is.ColumnString(
      'targetType',
      this,
    );
    targetId = _is.ColumnString(
      'targetId',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    previousValue = _is.ColumnString(
      'previousValue',
      this,
    );
    newValue = _is.ColumnString(
      'newValue',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AdminReviewUpdateTable updateTable;

  late final _is.ColumnUuid adminAuthUserId;

  late final _is.ColumnString adminDisplayName;

  late final _is.ColumnEnum<_ieetkefj.AdminActionType> actionType;

  late final _is.ColumnString targetType;

  late final _is.ColumnString targetId;

  late final _is.ColumnString reason;

  late final _is.ColumnString previousValue;

  late final _is.ColumnString newValue;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    adminAuthUserId,
    adminDisplayName,
    actionType,
    targetType,
    targetId,
    reason,
    previousValue,
    newValue,
    createdAt,
  ];
}

class AdminReviewInclude extends _is.IncludeObject {
  AdminReviewInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AdminReview.t;
}

class AdminReviewIncludeList extends _is.IncludeList {
  AdminReviewIncludeList._({
    _is.WhereExpressionBuilder<AdminReviewTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AdminReview.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AdminReview.t;
}

class AdminReviewRepository {
  const AdminReviewRepository._();

  /// Returns a list of [AdminReview]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<AdminReview>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AdminReview>(
      where: where?.call(AdminReview.t),
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AdminReview]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `AdminReview.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<AdminReview>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AdminReview>(
      where: where?.call(AdminReview.t),
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AdminReview] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<AdminReview?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminReviewTable>? where,
    int? offset,
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AdminReview>(
      where: where?.call(AdminReview.t),
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AdminReview] by its [id] or null if no such row exists.
  Future<AdminReview?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AdminReview>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AdminReview]s in the list and returns the inserted rows.
  ///
  /// The returned [AdminReview]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminReview>> insert(
    _is.DatabaseSession session,
    List<AdminReview> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AdminReview>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AdminReview] and returns the inserted row.
  ///
  /// The returned [AdminReview] will have its `id` field set.
  Future<AdminReview> insertRow(
    _is.DatabaseSession session,
    AdminReview row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AdminReview>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AdminReview]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [AdminReview]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminReview>> upsert(
    _is.DatabaseSession session,
    List<AdminReview> rows, {
    required _is.ColumnSelections<AdminReviewTable> conflictColumns,
    _is.ColumnSelections<AdminReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminReviewTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AdminReview>(
      rows,
      conflictColumns: conflictColumns(AdminReview.t),
      updateColumns: updateColumns?.call(AdminReview.t),
      updateWhere: updateWhere?.call(AdminReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AdminReview] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [AdminReview] will have its `id` field set.
  Future<AdminReview?> upsertRow(
    _is.DatabaseSession session,
    AdminReview row, {
    required _is.ColumnSelections<AdminReviewTable> conflictColumns,
    _is.ColumnSelections<AdminReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<AdminReviewTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AdminReview>(
      row,
      conflictColumns: conflictColumns(AdminReview.t),
      updateColumns: updateColumns?.call(AdminReview.t),
      updateWhere: updateWhere?.call(AdminReview.t),
      transaction: transaction,
    );
  }

  /// Updates all [AdminReview]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminReview>> update(
    _is.DatabaseSession session,
    List<AdminReview> rows, {
    _is.ColumnSelections<AdminReviewTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AdminReview>(
      rows,
      columns: columns?.call(AdminReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AdminReview]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AdminReview> updateRow(
    _is.DatabaseSession session,
    AdminReview row, {
    _is.ColumnSelections<AdminReviewTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AdminReview>(
      row,
      columns: columns?.call(AdminReview.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AdminReview] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AdminReview?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AdminReviewUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AdminReview>(
      id,
      columnValues: columnValues(AdminReview.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AdminReview]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminReview>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AdminReviewUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<AdminReviewTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AdminReview>(
      columnValues: columnValues(AdminReview.t.updateTable),
      where: where(AdminReview.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AdminReview]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminReview>> delete(
    _is.DatabaseSession session,
    List<AdminReview> rows, {
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AdminReview>(
      rows,
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AdminReview].
  Future<AdminReview> deleteRow(
    _is.DatabaseSession session,
    AdminReview row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AdminReview>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AdminReview>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminReviewTable> where,
    _is.OrderByBuilder<AdminReviewTable>? orderBy,
    _is.OrderByListBuilder<AdminReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AdminReview>(
      where: where(AdminReview.t),
      orderBy: orderBy?.call(AdminReview.t),
      orderByList: orderByList?.call(AdminReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AdminReviewTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AdminReview>(
      where: where?.call(AdminReview.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AdminReview] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AdminReviewTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AdminReview>(
      where: where(AdminReview.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

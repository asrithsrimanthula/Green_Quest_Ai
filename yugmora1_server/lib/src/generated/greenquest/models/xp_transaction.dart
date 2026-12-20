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

abstract class XPTransaction
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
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
    required _is.UuidValue authUserId,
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
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      submissionId: jsonSerialization['submissionId'] as int?,
      amount: jsonSerialization['amount'] as int,
      reason: jsonSerialization['reason'] as String,
      transactionKey: jsonSerialization['transactionKey'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = XPTransactionTable();

  static const db = XPTransactionRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  int userProfileId;

  int? submissionId;

  int amount;

  String reason;

  String transactionKey;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [XPTransaction]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  XPTransaction copyWith({
    int? id,
    _is.UuidValue? authUserId,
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

  static XPTransactionInclude include() {
    return XPTransactionInclude._();
  }

  static XPTransactionIncludeList includeList({
    _is.WhereExpressionBuilder<XPTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    XPTransactionInclude? include,
  }) {
    return XPTransactionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _XPTransactionImpl extends XPTransaction {
  _XPTransactionImpl({
    int? id,
    required _is.UuidValue authUserId,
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
  @_is.useResult
  @override
  XPTransaction copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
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

class XPTransactionUpdateTable extends _is.UpdateTable<XPTransactionTable> {
  XPTransactionUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<int, int> submissionId(int? value) => _is.ColumnValue(
    table.submissionId,
    value,
  );

  _is.ColumnValue<int, int> amount(int value) => _is.ColumnValue(
    table.amount,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> transactionKey(String value) =>
      _is.ColumnValue(
        table.transactionKey,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class XPTransactionTable extends _is.Table<int?> {
  XPTransactionTable({super.tableRelation})
    : super(tableName: 'xp_transaction') {
    updateTable = XPTransactionUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    submissionId = _is.ColumnInt(
      'submissionId',
      this,
    );
    amount = _is.ColumnInt(
      'amount',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    transactionKey = _is.ColumnString(
      'transactionKey',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final XPTransactionUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnInt userProfileId;

  late final _is.ColumnInt submissionId;

  late final _is.ColumnInt amount;

  late final _is.ColumnString reason;

  late final _is.ColumnString transactionKey;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    userProfileId,
    submissionId,
    amount,
    reason,
    transactionKey,
    createdAt,
  ];
}

class XPTransactionInclude extends _is.IncludeObject {
  XPTransactionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => XPTransaction.t;
}

class XPTransactionIncludeList extends _is.IncludeList {
  XPTransactionIncludeList._({
    _is.WhereExpressionBuilder<XPTransactionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(XPTransaction.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => XPTransaction.t;
}

class XPTransactionRepository {
  const XPTransactionRepository._();

  /// Returns a list of [XPTransaction]s matching the given query parameters.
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
  Future<List<XPTransaction>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<XPTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<XPTransaction>(
      where: where?.call(XPTransaction.t),
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [XPTransaction]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `XPTransaction.t`.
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
  _ida.Stream<List<XPTransaction>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<XPTransactionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<XPTransaction>(
      where: where?.call(XPTransaction.t),
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [XPTransaction] matching the given query parameters.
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
  Future<XPTransaction?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<XPTransactionTable>? where,
    int? offset,
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<XPTransaction>(
      where: where?.call(XPTransaction.t),
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [XPTransaction] by its [id] or null if no such row exists.
  Future<XPTransaction?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<XPTransaction>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [XPTransaction]s in the list and returns the inserted rows.
  ///
  /// The returned [XPTransaction]s will have their `id` fields set.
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
  Future<List<XPTransaction>> insert(
    _is.DatabaseSession session,
    List<XPTransaction> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<XPTransaction>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [XPTransaction] and returns the inserted row.
  ///
  /// The returned [XPTransaction] will have its `id` field set.
  Future<XPTransaction> insertRow(
    _is.DatabaseSession session,
    XPTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<XPTransaction>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [XPTransaction]s in the list and returns the resulting rows.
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
  /// The returned [XPTransaction]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<XPTransaction>> upsert(
    _is.DatabaseSession session,
    List<XPTransaction> rows, {
    required _is.ColumnSelections<XPTransactionTable> conflictColumns,
    _is.ColumnSelections<XPTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<XPTransactionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<XPTransaction>(
      rows,
      conflictColumns: conflictColumns(XPTransaction.t),
      updateColumns: updateColumns?.call(XPTransaction.t),
      updateWhere: updateWhere?.call(XPTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [XPTransaction] and returns the resulting row.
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
  /// The returned [XPTransaction] will have its `id` field set.
  Future<XPTransaction?> upsertRow(
    _is.DatabaseSession session,
    XPTransaction row, {
    required _is.ColumnSelections<XPTransactionTable> conflictColumns,
    _is.ColumnSelections<XPTransactionTable>? updateColumns,
    _is.WhereExpressionBuilder<XPTransactionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<XPTransaction>(
      row,
      conflictColumns: conflictColumns(XPTransaction.t),
      updateColumns: updateColumns?.call(XPTransaction.t),
      updateWhere: updateWhere?.call(XPTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates all [XPTransaction]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<XPTransaction>> update(
    _is.DatabaseSession session,
    List<XPTransaction> rows, {
    _is.ColumnSelections<XPTransactionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<XPTransaction>(
      rows,
      columns: columns?.call(XPTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [XPTransaction]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<XPTransaction> updateRow(
    _is.DatabaseSession session,
    XPTransaction row, {
    _is.ColumnSelections<XPTransactionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<XPTransaction>(
      row,
      columns: columns?.call(XPTransaction.t),
      transaction: transaction,
    );
  }

  /// Updates a single [XPTransaction] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<XPTransaction?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<XPTransactionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<XPTransaction>(
      id,
      columnValues: columnValues(XPTransaction.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [XPTransaction]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<XPTransaction>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<XPTransactionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<XPTransactionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<XPTransaction>(
      columnValues: columnValues(XPTransaction.t.updateTable),
      where: where(XPTransaction.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [XPTransaction]s in the list and returns the deleted rows.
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
  Future<List<XPTransaction>> delete(
    _is.DatabaseSession session,
    List<XPTransaction> rows, {
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<XPTransaction>(
      rows,
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [XPTransaction].
  Future<XPTransaction> deleteRow(
    _is.DatabaseSession session,
    XPTransaction row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<XPTransaction>(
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
  Future<List<XPTransaction>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<XPTransactionTable> where,
    _is.OrderByBuilder<XPTransactionTable>? orderBy,
    _is.OrderByListBuilder<XPTransactionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<XPTransaction>(
      where: where(XPTransaction.t),
      orderBy: orderBy?.call(XPTransaction.t),
      orderByList: orderByList?.call(XPTransaction.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<XPTransactionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<XPTransaction>(
      where: where?.call(XPTransaction.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [XPTransaction] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<XPTransactionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<XPTransaction>(
      where: where(XPTransaction.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

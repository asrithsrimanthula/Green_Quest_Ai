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

abstract class UserBadge
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  UserBadge._({
    this.id,
    required this.authUserId,
    required this.userProfileId,
    required this.badgeId,
    DateTime? earnedAt,
  }) : earnedAt = earnedAt ?? DateTime.now();

  factory UserBadge({
    int? id,
    required _is.UuidValue authUserId,
    required int userProfileId,
    required int badgeId,
    DateTime? earnedAt,
  }) = _UserBadgeImpl;

  factory UserBadge.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserBadge(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      badgeId: jsonSerialization['badgeId'] as int,
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
    );
  }

  static final t = UserBadgeTable();

  static const db = UserBadgeRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  int userProfileId;

  int badgeId;

  DateTime earnedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [UserBadge]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  UserBadge copyWith({
    int? id,
    _is.UuidValue? authUserId,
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

  static UserBadgeInclude include() {
    return UserBadgeInclude._();
  }

  static UserBadgeIncludeList includeList({
    _is.WhereExpressionBuilder<UserBadgeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    UserBadgeInclude? include,
  }) {
    return UserBadgeIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserBadgeImpl extends UserBadge {
  _UserBadgeImpl({
    int? id,
    required _is.UuidValue authUserId,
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
  @_is.useResult
  @override
  UserBadge copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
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

class UserBadgeUpdateTable extends _is.UpdateTable<UserBadgeTable> {
  UserBadgeUpdateTable(super.table);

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

  _is.ColumnValue<int, int> badgeId(int value) => _is.ColumnValue(
    table.badgeId,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> earnedAt(DateTime value) =>
      _is.ColumnValue(
        table.earnedAt,
        value,
      );
}

class UserBadgeTable extends _is.Table<int?> {
  UserBadgeTable({super.tableRelation}) : super(tableName: 'user_badge') {
    updateTable = UserBadgeUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    badgeId = _is.ColumnInt(
      'badgeId',
      this,
    );
    earnedAt = _is.ColumnDateTime(
      'earnedAt',
      this,
      hasDefault: true,
    );
  }

  late final UserBadgeUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnInt userProfileId;

  late final _is.ColumnInt badgeId;

  late final _is.ColumnDateTime earnedAt;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    userProfileId,
    badgeId,
    earnedAt,
  ];
}

class UserBadgeInclude extends _is.IncludeObject {
  UserBadgeInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => UserBadge.t;
}

class UserBadgeIncludeList extends _is.IncludeList {
  UserBadgeIncludeList._({
    _is.WhereExpressionBuilder<UserBadgeTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(UserBadge.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => UserBadge.t;
}

class UserBadgeRepository {
  const UserBadgeRepository._();

  /// Returns a list of [UserBadge]s matching the given query parameters.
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
  Future<List<UserBadge>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserBadgeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<UserBadge>(
      where: where?.call(UserBadge.t),
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [UserBadge]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `UserBadge.t`.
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
  _ida.Stream<List<UserBadge>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserBadgeTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<UserBadge>(
      where: where?.call(UserBadge.t),
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [UserBadge] matching the given query parameters.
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
  Future<UserBadge?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserBadgeTable>? where,
    int? offset,
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<UserBadge>(
      where: where?.call(UserBadge.t),
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [UserBadge] by its [id] or null if no such row exists.
  Future<UserBadge?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<UserBadge>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [UserBadge]s in the list and returns the inserted rows.
  ///
  /// The returned [UserBadge]s will have their `id` fields set.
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
  Future<List<UserBadge>> insert(
    _is.DatabaseSession session,
    List<UserBadge> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<UserBadge>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [UserBadge] and returns the inserted row.
  ///
  /// The returned [UserBadge] will have its `id` field set.
  Future<UserBadge> insertRow(
    _is.DatabaseSession session,
    UserBadge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<UserBadge>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [UserBadge]s in the list and returns the resulting rows.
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
  /// The returned [UserBadge]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserBadge>> upsert(
    _is.DatabaseSession session,
    List<UserBadge> rows, {
    required _is.ColumnSelections<UserBadgeTable> conflictColumns,
    _is.ColumnSelections<UserBadgeTable>? updateColumns,
    _is.WhereExpressionBuilder<UserBadgeTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<UserBadge>(
      rows,
      conflictColumns: conflictColumns(UserBadge.t),
      updateColumns: updateColumns?.call(UserBadge.t),
      updateWhere: updateWhere?.call(UserBadge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [UserBadge] and returns the resulting row.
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
  /// The returned [UserBadge] will have its `id` field set.
  Future<UserBadge?> upsertRow(
    _is.DatabaseSession session,
    UserBadge row, {
    required _is.ColumnSelections<UserBadgeTable> conflictColumns,
    _is.ColumnSelections<UserBadgeTable>? updateColumns,
    _is.WhereExpressionBuilder<UserBadgeTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<UserBadge>(
      row,
      conflictColumns: conflictColumns(UserBadge.t),
      updateColumns: updateColumns?.call(UserBadge.t),
      updateWhere: updateWhere?.call(UserBadge.t),
      transaction: transaction,
    );
  }

  /// Updates all [UserBadge]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserBadge>> update(
    _is.DatabaseSession session,
    List<UserBadge> rows, {
    _is.ColumnSelections<UserBadgeTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<UserBadge>(
      rows,
      columns: columns?.call(UserBadge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [UserBadge]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<UserBadge> updateRow(
    _is.DatabaseSession session,
    UserBadge row, {
    _is.ColumnSelections<UserBadgeTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<UserBadge>(
      row,
      columns: columns?.call(UserBadge.t),
      transaction: transaction,
    );
  }

  /// Updates a single [UserBadge] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<UserBadge?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<UserBadgeUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<UserBadge>(
      id,
      columnValues: columnValues(UserBadge.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [UserBadge]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<UserBadge>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<UserBadgeUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<UserBadgeTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<UserBadge>(
      columnValues: columnValues(UserBadge.t.updateTable),
      where: where(UserBadge.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [UserBadge]s in the list and returns the deleted rows.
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
  Future<List<UserBadge>> delete(
    _is.DatabaseSession session,
    List<UserBadge> rows, {
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<UserBadge>(
      rows,
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [UserBadge].
  Future<UserBadge> deleteRow(
    _is.DatabaseSession session,
    UserBadge row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<UserBadge>(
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
  Future<List<UserBadge>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserBadgeTable> where,
    _is.OrderByBuilder<UserBadgeTable>? orderBy,
    _is.OrderByListBuilder<UserBadgeTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<UserBadge>(
      where: where(UserBadge.t),
      orderBy: orderBy?.call(UserBadge.t),
      orderByList: orderByList?.call(UserBadge.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<UserBadgeTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<UserBadge>(
      where: where?.call(UserBadge.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [UserBadge] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<UserBadgeTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<UserBadge>(
      where: where(UserBadge.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

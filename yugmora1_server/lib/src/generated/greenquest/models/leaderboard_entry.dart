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
import '../../greenquest/models/leaderboard_period.dart' as _iwyu26xf;

abstract class LeaderboardEntry
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  LeaderboardEntry._({
    this.id,
    required this.userProfileId,
    required this.period,
    required this.periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) : xp = xp ?? 0,
       completedCount = completedCount ?? 0,
       updatedAt = updatedAt ?? DateTime.now();

  factory LeaderboardEntry({
    int? id,
    required int userProfileId,
    required _iwyu26xf.LeaderboardPeriod period,
    required String periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) = _LeaderboardEntryImpl;

  factory LeaderboardEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardEntry(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      period: _iwyu26xf.LeaderboardPeriod.fromJson(
        (jsonSerialization['period'] as String),
      ),
      periodKey: jsonSerialization['periodKey'] as String,
      xp: jsonSerialization['xp'] as int?,
      completedCount: jsonSerialization['completedCount'] as int?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  static final t = LeaderboardEntryTable();

  static const db = LeaderboardEntryRepository._();

  @override
  int? id;

  int userProfileId;

  _iwyu26xf.LeaderboardPeriod period;

  String periodKey;

  int xp;

  int completedCount;

  DateTime updatedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  LeaderboardEntry copyWith({
    int? id,
    int? userProfileId,
    _iwyu26xf.LeaderboardPeriod? period,
    String? periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardEntry',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'period': period.toJson(),
      'periodKey': periodKey,
      'xp': xp,
      'completedCount': completedCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardEntry',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'period': period.toJson(),
      'periodKey': periodKey,
      'xp': xp,
      'completedCount': completedCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  static LeaderboardEntryInclude include() {
    return LeaderboardEntryInclude._();
  }

  static LeaderboardEntryIncludeList includeList({
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    LeaderboardEntryInclude? include,
  }) {
    return LeaderboardEntryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LeaderboardEntryImpl extends LeaderboardEntry {
  _LeaderboardEntryImpl({
    int? id,
    required int userProfileId,
    required _iwyu26xf.LeaderboardPeriod period,
    required String periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         period: period,
         periodKey: periodKey,
         xp: xp,
         completedCount: completedCount,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  LeaderboardEntry copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    _iwyu26xf.LeaderboardPeriod? period,
    String? periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) {
    return LeaderboardEntry(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      period: period ?? this.period,
      periodKey: periodKey ?? this.periodKey,
      xp: xp ?? this.xp,
      completedCount: completedCount ?? this.completedCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class LeaderboardEntryUpdateTable
    extends _is.UpdateTable<LeaderboardEntryTable> {
  LeaderboardEntryUpdateTable(super.table);

  _is.ColumnValue<int, int> userProfileId(int value) => _is.ColumnValue(
    table.userProfileId,
    value,
  );

  _is.ColumnValue<_iwyu26xf.LeaderboardPeriod, _iwyu26xf.LeaderboardPeriod>
  period(_iwyu26xf.LeaderboardPeriod value) => _is.ColumnValue(
    table.period,
    value,
  );

  _is.ColumnValue<String, String> periodKey(String value) => _is.ColumnValue(
    table.periodKey,
    value,
  );

  _is.ColumnValue<int, int> xp(int value) => _is.ColumnValue(
    table.xp,
    value,
  );

  _is.ColumnValue<int, int> completedCount(int value) => _is.ColumnValue(
    table.completedCount,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _is.ColumnValue(
        table.updatedAt,
        value,
      );
}

class LeaderboardEntryTable extends _is.Table<int?> {
  LeaderboardEntryTable({super.tableRelation})
    : super(tableName: 'leaderboard_entry') {
    updateTable = LeaderboardEntryUpdateTable(this);
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    period = _is.ColumnEnum(
      'period',
      this,
      _is.EnumSerialization.byName,
    );
    periodKey = _is.ColumnString(
      'periodKey',
      this,
    );
    xp = _is.ColumnInt(
      'xp',
      this,
      hasDefault: true,
    );
    completedCount = _is.ColumnInt(
      'completedCount',
      this,
      hasDefault: true,
    );
    updatedAt = _is.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
  }

  late final LeaderboardEntryUpdateTable updateTable;

  late final _is.ColumnInt userProfileId;

  late final _is.ColumnEnum<_iwyu26xf.LeaderboardPeriod> period;

  late final _is.ColumnString periodKey;

  late final _is.ColumnInt xp;

  late final _is.ColumnInt completedCount;

  late final _is.ColumnDateTime updatedAt;

  @override
  List<_is.Column> get columns => [
    id,
    userProfileId,
    period,
    periodKey,
    xp,
    completedCount,
    updatedAt,
  ];
}

class LeaderboardEntryInclude extends _is.IncludeObject {
  LeaderboardEntryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => LeaderboardEntry.t;
}

class LeaderboardEntryIncludeList extends _is.IncludeList {
  LeaderboardEntryIncludeList._({
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LeaderboardEntry.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => LeaderboardEntry.t;
}

class LeaderboardEntryRepository {
  const LeaderboardEntryRepository._();

  /// Returns a list of [LeaderboardEntry]s matching the given query parameters.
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
  Future<List<LeaderboardEntry>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LeaderboardEntry>(
      where: where?.call(LeaderboardEntry.t),
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [LeaderboardEntry]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `LeaderboardEntry.t`.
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
  _ida.Stream<List<LeaderboardEntry>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<LeaderboardEntry>(
      where: where?.call(LeaderboardEntry.t),
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [LeaderboardEntry] matching the given query parameters.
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
  Future<LeaderboardEntry?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? where,
    int? offset,
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LeaderboardEntry>(
      where: where?.call(LeaderboardEntry.t),
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LeaderboardEntry] by its [id] or null if no such row exists.
  Future<LeaderboardEntry?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LeaderboardEntry>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LeaderboardEntry]s in the list and returns the inserted rows.
  ///
  /// The returned [LeaderboardEntry]s will have their `id` fields set.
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
  Future<List<LeaderboardEntry>> insert(
    _is.DatabaseSession session,
    List<LeaderboardEntry> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<LeaderboardEntry>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [LeaderboardEntry] and returns the inserted row.
  ///
  /// The returned [LeaderboardEntry] will have its `id` field set.
  Future<LeaderboardEntry> insertRow(
    _is.DatabaseSession session,
    LeaderboardEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<LeaderboardEntry>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [LeaderboardEntry]s in the list and returns the resulting rows.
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
  /// The returned [LeaderboardEntry]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LeaderboardEntry>> upsert(
    _is.DatabaseSession session,
    List<LeaderboardEntry> rows, {
    required _is.ColumnSelections<LeaderboardEntryTable> conflictColumns,
    _is.ColumnSelections<LeaderboardEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<LeaderboardEntry>(
      rows,
      conflictColumns: conflictColumns(LeaderboardEntry.t),
      updateColumns: updateColumns?.call(LeaderboardEntry.t),
      updateWhere: updateWhere?.call(LeaderboardEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [LeaderboardEntry] and returns the resulting row.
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
  /// The returned [LeaderboardEntry] will have its `id` field set.
  Future<LeaderboardEntry?> upsertRow(
    _is.DatabaseSession session,
    LeaderboardEntry row, {
    required _is.ColumnSelections<LeaderboardEntryTable> conflictColumns,
    _is.ColumnSelections<LeaderboardEntryTable>? updateColumns,
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<LeaderboardEntry>(
      row,
      conflictColumns: conflictColumns(LeaderboardEntry.t),
      updateColumns: updateColumns?.call(LeaderboardEntry.t),
      updateWhere: updateWhere?.call(LeaderboardEntry.t),
      transaction: transaction,
    );
  }

  /// Updates all [LeaderboardEntry]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LeaderboardEntry>> update(
    _is.DatabaseSession session,
    List<LeaderboardEntry> rows, {
    _is.ColumnSelections<LeaderboardEntryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<LeaderboardEntry>(
      rows,
      columns: columns?.call(LeaderboardEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [LeaderboardEntry]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LeaderboardEntry> updateRow(
    _is.DatabaseSession session,
    LeaderboardEntry row, {
    _is.ColumnSelections<LeaderboardEntryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<LeaderboardEntry>(
      row,
      columns: columns?.call(LeaderboardEntry.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LeaderboardEntry] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LeaderboardEntry?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<LeaderboardEntryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<LeaderboardEntry>(
      id,
      columnValues: columnValues(LeaderboardEntry.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LeaderboardEntry]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<LeaderboardEntry>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<LeaderboardEntryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<LeaderboardEntryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<LeaderboardEntry>(
      columnValues: columnValues(LeaderboardEntry.t.updateTable),
      where: where(LeaderboardEntry.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [LeaderboardEntry]s in the list and returns the deleted rows.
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
  Future<List<LeaderboardEntry>> delete(
    _is.DatabaseSession session,
    List<LeaderboardEntry> rows, {
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<LeaderboardEntry>(
      rows,
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [LeaderboardEntry].
  Future<LeaderboardEntry> deleteRow(
    _is.DatabaseSession session,
    LeaderboardEntry row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LeaderboardEntry>(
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
  Future<List<LeaderboardEntry>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LeaderboardEntryTable> where,
    _is.OrderByBuilder<LeaderboardEntryTable>? orderBy,
    _is.OrderByListBuilder<LeaderboardEntryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<LeaderboardEntry>(
      where: where(LeaderboardEntry.t),
      orderBy: orderBy?.call(LeaderboardEntry.t),
      orderByList: orderByList?.call(LeaderboardEntry.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<LeaderboardEntryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<LeaderboardEntry>(
      where: where?.call(LeaderboardEntry.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LeaderboardEntry] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<LeaderboardEntryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LeaderboardEntry>(
      where: where(LeaderboardEntry.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

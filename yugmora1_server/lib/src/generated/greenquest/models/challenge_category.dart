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

abstract class ChallengeCategory
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ChallengeCategory._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.iconName,
    required this.colorHex,
    int? sortOrder,
  }) : sortOrder = sortOrder ?? 0;

  factory ChallengeCategory({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String iconName,
    required String colorHex,
    int? sortOrder,
  }) = _ChallengeCategoryImpl;

  factory ChallengeCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChallengeCategory(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      iconName: jsonSerialization['iconName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int?,
    );
  }

  static final t = ChallengeCategoryTable();

  static const db = ChallengeCategoryRepository._();

  @override
  int? id;

  String slug;

  String name;

  String description;

  String iconName;

  String colorHex;

  int sortOrder;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ChallengeCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ChallengeCategory copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    String? iconName,
    String? colorHex,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChallengeCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChallengeCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'sortOrder': sortOrder,
    };
  }

  static ChallengeCategoryInclude include() {
    return ChallengeCategoryInclude._();
  }

  static ChallengeCategoryIncludeList includeList({
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    ChallengeCategoryInclude? include,
  }) {
    return ChallengeCategoryIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeCategoryImpl extends ChallengeCategory {
  _ChallengeCategoryImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String iconName,
    required String colorHex,
    int? sortOrder,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         iconName: iconName,
         colorHex: colorHex,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [ChallengeCategory]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ChallengeCategory copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    String? iconName,
    String? colorHex,
    int? sortOrder,
  }) {
    return ChallengeCategory(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

class ChallengeCategoryUpdateTable
    extends _is.UpdateTable<ChallengeCategoryTable> {
  ChallengeCategoryUpdateTable(super.table);

  _is.ColumnValue<String, String> slug(String value) => _is.ColumnValue(
    table.slug,
    value,
  );

  _is.ColumnValue<String, String> name(String value) => _is.ColumnValue(
    table.name,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> iconName(String value) => _is.ColumnValue(
    table.iconName,
    value,
  );

  _is.ColumnValue<String, String> colorHex(String value) => _is.ColumnValue(
    table.colorHex,
    value,
  );

  _is.ColumnValue<int, int> sortOrder(int value) => _is.ColumnValue(
    table.sortOrder,
    value,
  );
}

class ChallengeCategoryTable extends _is.Table<int?> {
  ChallengeCategoryTable({super.tableRelation})
    : super(tableName: 'challenge_category') {
    updateTable = ChallengeCategoryUpdateTable(this);
    slug = _is.ColumnString(
      'slug',
      this,
    );
    name = _is.ColumnString(
      'name',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    iconName = _is.ColumnString(
      'iconName',
      this,
    );
    colorHex = _is.ColumnString(
      'colorHex',
      this,
    );
    sortOrder = _is.ColumnInt(
      'sortOrder',
      this,
      hasDefault: true,
    );
  }

  late final ChallengeCategoryUpdateTable updateTable;

  late final _is.ColumnString slug;

  late final _is.ColumnString name;

  late final _is.ColumnString description;

  late final _is.ColumnString iconName;

  late final _is.ColumnString colorHex;

  late final _is.ColumnInt sortOrder;

  @override
  List<_is.Column> get columns => [
    id,
    slug,
    name,
    description,
    iconName,
    colorHex,
    sortOrder,
  ];
}

class ChallengeCategoryInclude extends _is.IncludeObject {
  ChallengeCategoryInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ChallengeCategory.t;
}

class ChallengeCategoryIncludeList extends _is.IncludeList {
  ChallengeCategoryIncludeList._({
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ChallengeCategory.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ChallengeCategory.t;
}

class ChallengeCategoryRepository {
  const ChallengeCategoryRepository._();

  /// Returns a list of [ChallengeCategory]s matching the given query parameters.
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
  Future<List<ChallengeCategory>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ChallengeCategory>(
      where: where?.call(ChallengeCategory.t),
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ChallengeCategory]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ChallengeCategory.t`.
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
  _ida.Stream<List<ChallengeCategory>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ChallengeCategory>(
      where: where?.call(ChallengeCategory.t),
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ChallengeCategory] matching the given query parameters.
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
  Future<ChallengeCategory?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? where,
    int? offset,
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ChallengeCategory>(
      where: where?.call(ChallengeCategory.t),
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ChallengeCategory] by its [id] or null if no such row exists.
  Future<ChallengeCategory?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ChallengeCategory>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ChallengeCategory]s in the list and returns the inserted rows.
  ///
  /// The returned [ChallengeCategory]s will have their `id` fields set.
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
  Future<List<ChallengeCategory>> insert(
    _is.DatabaseSession session,
    List<ChallengeCategory> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ChallengeCategory>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ChallengeCategory] and returns the inserted row.
  ///
  /// The returned [ChallengeCategory] will have its `id` field set.
  Future<ChallengeCategory> insertRow(
    _is.DatabaseSession session,
    ChallengeCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ChallengeCategory>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ChallengeCategory]s in the list and returns the resulting rows.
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
  /// The returned [ChallengeCategory]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeCategory>> upsert(
    _is.DatabaseSession session,
    List<ChallengeCategory> rows, {
    required _is.ColumnSelections<ChallengeCategoryTable> conflictColumns,
    _is.ColumnSelections<ChallengeCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ChallengeCategory>(
      rows,
      conflictColumns: conflictColumns(ChallengeCategory.t),
      updateColumns: updateColumns?.call(ChallengeCategory.t),
      updateWhere: updateWhere?.call(ChallengeCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ChallengeCategory] and returns the resulting row.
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
  /// The returned [ChallengeCategory] will have its `id` field set.
  Future<ChallengeCategory?> upsertRow(
    _is.DatabaseSession session,
    ChallengeCategory row, {
    required _is.ColumnSelections<ChallengeCategoryTable> conflictColumns,
    _is.ColumnSelections<ChallengeCategoryTable>? updateColumns,
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ChallengeCategory>(
      row,
      conflictColumns: conflictColumns(ChallengeCategory.t),
      updateColumns: updateColumns?.call(ChallengeCategory.t),
      updateWhere: updateWhere?.call(ChallengeCategory.t),
      transaction: transaction,
    );
  }

  /// Updates all [ChallengeCategory]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeCategory>> update(
    _is.DatabaseSession session,
    List<ChallengeCategory> rows, {
    _is.ColumnSelections<ChallengeCategoryTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ChallengeCategory>(
      rows,
      columns: columns?.call(ChallengeCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ChallengeCategory]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ChallengeCategory> updateRow(
    _is.DatabaseSession session,
    ChallengeCategory row, {
    _is.ColumnSelections<ChallengeCategoryTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ChallengeCategory>(
      row,
      columns: columns?.call(ChallengeCategory.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ChallengeCategory] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ChallengeCategory?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ChallengeCategoryUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ChallengeCategory>(
      id,
      columnValues: columnValues(ChallengeCategory.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ChallengeCategory]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ChallengeCategory>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ChallengeCategoryUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ChallengeCategoryTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ChallengeCategory>(
      columnValues: columnValues(ChallengeCategory.t.updateTable),
      where: where(ChallengeCategory.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ChallengeCategory]s in the list and returns the deleted rows.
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
  Future<List<ChallengeCategory>> delete(
    _is.DatabaseSession session,
    List<ChallengeCategory> rows, {
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ChallengeCategory>(
      rows,
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ChallengeCategory].
  Future<ChallengeCategory> deleteRow(
    _is.DatabaseSession session,
    ChallengeCategory row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ChallengeCategory>(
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
  Future<List<ChallengeCategory>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeCategoryTable> where,
    _is.OrderByBuilder<ChallengeCategoryTable>? orderBy,
    _is.OrderByListBuilder<ChallengeCategoryTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ChallengeCategory>(
      where: where(ChallengeCategory.t),
      orderBy: orderBy?.call(ChallengeCategory.t),
      orderByList: orderByList?.call(ChallengeCategory.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ChallengeCategoryTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ChallengeCategory>(
      where: where?.call(ChallengeCategory.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ChallengeCategory] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ChallengeCategoryTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ChallengeCategory>(
      where: where(ChallengeCategory.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

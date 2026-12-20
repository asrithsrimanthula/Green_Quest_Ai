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

abstract class ImageFingerprint
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  ImageFingerprint._({
    this.id,
    required this.submissionId,
    required this.authUserId,
    required this.challengeId,
    required this.sha256Hash,
    required this.perceptualHash,
    this.colorHistogram,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ImageFingerprint({
    int? id,
    required int submissionId,
    required _is.UuidValue authUserId,
    required int challengeId,
    required String sha256Hash,
    required String perceptualHash,
    String? colorHistogram,
    DateTime? createdAt,
  }) = _ImageFingerprintImpl;

  factory ImageFingerprint.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImageFingerprint(
      id: jsonSerialization['id'] as int?,
      submissionId: jsonSerialization['submissionId'] as int,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      challengeId: jsonSerialization['challengeId'] as int,
      sha256Hash: jsonSerialization['sha256Hash'] as String,
      perceptualHash: jsonSerialization['perceptualHash'] as String,
      colorHistogram: jsonSerialization['colorHistogram'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  static final t = ImageFingerprintTable();

  static const db = ImageFingerprintRepository._();

  @override
  int? id;

  int submissionId;

  _is.UuidValue authUserId;

  int challengeId;

  String sha256Hash;

  String perceptualHash;

  String? colorHistogram;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [ImageFingerprint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  ImageFingerprint copyWith({
    int? id,
    int? submissionId,
    _is.UuidValue? authUserId,
    int? challengeId,
    String? sha256Hash,
    String? perceptualHash,
    String? colorHistogram,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImageFingerprint',
      if (id != null) 'id': id,
      'submissionId': submissionId,
      'authUserId': authUserId.toJson(),
      'challengeId': challengeId,
      'sha256Hash': sha256Hash,
      'perceptualHash': perceptualHash,
      if (colorHistogram != null) 'colorHistogram': colorHistogram,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ImageFingerprint',
      if (id != null) 'id': id,
      'submissionId': submissionId,
      'authUserId': authUserId.toJson(),
      'challengeId': challengeId,
      'sha256Hash': sha256Hash,
      'perceptualHash': perceptualHash,
      if (colorHistogram != null) 'colorHistogram': colorHistogram,
      'createdAt': createdAt.toJson(),
    };
  }

  static ImageFingerprintInclude include() {
    return ImageFingerprintInclude._();
  }

  static ImageFingerprintIncludeList includeList({
    _is.WhereExpressionBuilder<ImageFingerprintTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    ImageFingerprintInclude? include,
  }) {
    return ImageFingerprintIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ImageFingerprintImpl extends ImageFingerprint {
  _ImageFingerprintImpl({
    int? id,
    required int submissionId,
    required _is.UuidValue authUserId,
    required int challengeId,
    required String sha256Hash,
    required String perceptualHash,
    String? colorHistogram,
    DateTime? createdAt,
  }) : super._(
         id: id,
         submissionId: submissionId,
         authUserId: authUserId,
         challengeId: challengeId,
         sha256Hash: sha256Hash,
         perceptualHash: perceptualHash,
         colorHistogram: colorHistogram,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ImageFingerprint]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  ImageFingerprint copyWith({
    Object? id = _Undefined,
    int? submissionId,
    _is.UuidValue? authUserId,
    int? challengeId,
    String? sha256Hash,
    String? perceptualHash,
    Object? colorHistogram = _Undefined,
    DateTime? createdAt,
  }) {
    return ImageFingerprint(
      id: id is int? ? id : this.id,
      submissionId: submissionId ?? this.submissionId,
      authUserId: authUserId ?? this.authUserId,
      challengeId: challengeId ?? this.challengeId,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      perceptualHash: perceptualHash ?? this.perceptualHash,
      colorHistogram: colorHistogram is String?
          ? colorHistogram
          : this.colorHistogram,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class ImageFingerprintUpdateTable
    extends _is.UpdateTable<ImageFingerprintTable> {
  ImageFingerprintUpdateTable(super.table);

  _is.ColumnValue<int, int> submissionId(int value) => _is.ColumnValue(
    table.submissionId,
    value,
  );

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> authUserId(
    _is.UuidValue value,
  ) => _is.ColumnValue(
    table.authUserId,
    value,
  );

  _is.ColumnValue<int, int> challengeId(int value) => _is.ColumnValue(
    table.challengeId,
    value,
  );

  _is.ColumnValue<String, String> sha256Hash(String value) => _is.ColumnValue(
    table.sha256Hash,
    value,
  );

  _is.ColumnValue<String, String> perceptualHash(String value) =>
      _is.ColumnValue(
        table.perceptualHash,
        value,
      );

  _is.ColumnValue<String, String> colorHistogram(String? value) =>
      _is.ColumnValue(
        table.colorHistogram,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class ImageFingerprintTable extends _is.Table<int?> {
  ImageFingerprintTable({super.tableRelation})
    : super(tableName: 'image_fingerprint') {
    updateTable = ImageFingerprintUpdateTable(this);
    submissionId = _is.ColumnInt(
      'submissionId',
      this,
    );
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    challengeId = _is.ColumnInt(
      'challengeId',
      this,
    );
    sha256Hash = _is.ColumnString(
      'sha256Hash',
      this,
    );
    perceptualHash = _is.ColumnString(
      'perceptualHash',
      this,
    );
    colorHistogram = _is.ColumnString(
      'colorHistogram',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final ImageFingerprintUpdateTable updateTable;

  late final _is.ColumnInt submissionId;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnInt challengeId;

  late final _is.ColumnString sha256Hash;

  late final _is.ColumnString perceptualHash;

  late final _is.ColumnString colorHistogram;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    submissionId,
    authUserId,
    challengeId,
    sha256Hash,
    perceptualHash,
    colorHistogram,
    createdAt,
  ];
}

class ImageFingerprintInclude extends _is.IncludeObject {
  ImageFingerprintInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => ImageFingerprint.t;
}

class ImageFingerprintIncludeList extends _is.IncludeList {
  ImageFingerprintIncludeList._({
    _is.WhereExpressionBuilder<ImageFingerprintTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ImageFingerprint.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => ImageFingerprint.t;
}

class ImageFingerprintRepository {
  const ImageFingerprintRepository._();

  /// Returns a list of [ImageFingerprint]s matching the given query parameters.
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
  Future<List<ImageFingerprint>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImageFingerprintTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<ImageFingerprint>(
      where: where?.call(ImageFingerprint.t),
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [ImageFingerprint]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `ImageFingerprint.t`.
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
  _ida.Stream<List<ImageFingerprint>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImageFingerprintTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<ImageFingerprint>(
      where: where?.call(ImageFingerprint.t),
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [ImageFingerprint] matching the given query parameters.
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
  Future<ImageFingerprint?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImageFingerprintTable>? where,
    int? offset,
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<ImageFingerprint>(
      where: where?.call(ImageFingerprint.t),
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [ImageFingerprint] by its [id] or null if no such row exists.
  Future<ImageFingerprint?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<ImageFingerprint>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [ImageFingerprint]s in the list and returns the inserted rows.
  ///
  /// The returned [ImageFingerprint]s will have their `id` fields set.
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
  Future<List<ImageFingerprint>> insert(
    _is.DatabaseSession session,
    List<ImageFingerprint> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<ImageFingerprint>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [ImageFingerprint] and returns the inserted row.
  ///
  /// The returned [ImageFingerprint] will have its `id` field set.
  Future<ImageFingerprint> insertRow(
    _is.DatabaseSession session,
    ImageFingerprint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<ImageFingerprint>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [ImageFingerprint]s in the list and returns the resulting rows.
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
  /// The returned [ImageFingerprint]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImageFingerprint>> upsert(
    _is.DatabaseSession session,
    List<ImageFingerprint> rows, {
    required _is.ColumnSelections<ImageFingerprintTable> conflictColumns,
    _is.ColumnSelections<ImageFingerprintTable>? updateColumns,
    _is.WhereExpressionBuilder<ImageFingerprintTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<ImageFingerprint>(
      rows,
      conflictColumns: conflictColumns(ImageFingerprint.t),
      updateColumns: updateColumns?.call(ImageFingerprint.t),
      updateWhere: updateWhere?.call(ImageFingerprint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [ImageFingerprint] and returns the resulting row.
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
  /// The returned [ImageFingerprint] will have its `id` field set.
  Future<ImageFingerprint?> upsertRow(
    _is.DatabaseSession session,
    ImageFingerprint row, {
    required _is.ColumnSelections<ImageFingerprintTable> conflictColumns,
    _is.ColumnSelections<ImageFingerprintTable>? updateColumns,
    _is.WhereExpressionBuilder<ImageFingerprintTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<ImageFingerprint>(
      row,
      conflictColumns: conflictColumns(ImageFingerprint.t),
      updateColumns: updateColumns?.call(ImageFingerprint.t),
      updateWhere: updateWhere?.call(ImageFingerprint.t),
      transaction: transaction,
    );
  }

  /// Updates all [ImageFingerprint]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImageFingerprint>> update(
    _is.DatabaseSession session,
    List<ImageFingerprint> rows, {
    _is.ColumnSelections<ImageFingerprintTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<ImageFingerprint>(
      rows,
      columns: columns?.call(ImageFingerprint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [ImageFingerprint]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ImageFingerprint> updateRow(
    _is.DatabaseSession session,
    ImageFingerprint row, {
    _is.ColumnSelections<ImageFingerprintTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<ImageFingerprint>(
      row,
      columns: columns?.call(ImageFingerprint.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ImageFingerprint] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ImageFingerprint?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<ImageFingerprintUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<ImageFingerprint>(
      id,
      columnValues: columnValues(ImageFingerprint.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ImageFingerprint]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<ImageFingerprint>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<ImageFingerprintUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<ImageFingerprintTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<ImageFingerprint>(
      columnValues: columnValues(ImageFingerprint.t.updateTable),
      where: where(ImageFingerprint.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [ImageFingerprint]s in the list and returns the deleted rows.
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
  Future<List<ImageFingerprint>> delete(
    _is.DatabaseSession session,
    List<ImageFingerprint> rows, {
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<ImageFingerprint>(
      rows,
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [ImageFingerprint].
  Future<ImageFingerprint> deleteRow(
    _is.DatabaseSession session,
    ImageFingerprint row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ImageFingerprint>(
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
  Future<List<ImageFingerprint>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ImageFingerprintTable> where,
    _is.OrderByBuilder<ImageFingerprintTable>? orderBy,
    _is.OrderByListBuilder<ImageFingerprintTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<ImageFingerprint>(
      where: where(ImageFingerprint.t),
      orderBy: orderBy?.call(ImageFingerprint.t),
      orderByList: orderByList?.call(ImageFingerprint.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<ImageFingerprintTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<ImageFingerprint>(
      where: where?.call(ImageFingerprint.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [ImageFingerprint] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<ImageFingerprintTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<ImageFingerprint>(
      where: where(ImageFingerprint.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

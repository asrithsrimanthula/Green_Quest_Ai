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

abstract class AIVerificationResult
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  AIVerificationResult._({
    this.id,
    required this.submissionId,
    required this.sha256Hash,
    required this.perceptualHash,
    bool? exactDuplicateFound,
    bool? similarImageFound,
    this.similarSubmissionId,
    double? similarityScore,
    double? activityRelevanceScore,
    required this.matchedLabels,
    required this.decision,
    required this.reason,
    required this.modelVersion,
    DateTime? analyzedAt,
  }) : exactDuplicateFound = exactDuplicateFound ?? false,
       similarImageFound = similarImageFound ?? false,
       similarityScore = similarityScore ?? 0.0,
       activityRelevanceScore = activityRelevanceScore ?? 0.0,
       analyzedAt = analyzedAt ?? DateTime.now();

  factory AIVerificationResult({
    int? id,
    required int submissionId,
    required String sha256Hash,
    required String perceptualHash,
    bool? exactDuplicateFound,
    bool? similarImageFound,
    int? similarSubmissionId,
    double? similarityScore,
    double? activityRelevanceScore,
    required String matchedLabels,
    required String decision,
    required String reason,
    required String modelVersion,
    DateTime? analyzedAt,
  }) = _AIVerificationResultImpl;

  factory AIVerificationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AIVerificationResult(
      id: jsonSerialization['id'] as int?,
      submissionId: jsonSerialization['submissionId'] as int,
      sha256Hash: jsonSerialization['sha256Hash'] as String,
      perceptualHash: jsonSerialization['perceptualHash'] as String,
      exactDuplicateFound: jsonSerialization['exactDuplicateFound'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['exactDuplicateFound'],
            ),
      similarImageFound: jsonSerialization['similarImageFound'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['similarImageFound'],
            ),
      similarSubmissionId: jsonSerialization['similarSubmissionId'] as int?,
      similarityScore: (jsonSerialization['similarityScore'] as num?)
          ?.toDouble(),
      activityRelevanceScore:
          (jsonSerialization['activityRelevanceScore'] as num?)?.toDouble(),
      matchedLabels: jsonSerialization['matchedLabels'] as String,
      decision: jsonSerialization['decision'] as String,
      reason: jsonSerialization['reason'] as String,
      modelVersion: jsonSerialization['modelVersion'] as String,
      analyzedAt: jsonSerialization['analyzedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['analyzedAt']),
    );
  }

  static final t = AIVerificationResultTable();

  static const db = AIVerificationResultRepository._();

  @override
  int? id;

  int submissionId;

  String sha256Hash;

  String perceptualHash;

  bool exactDuplicateFound;

  bool similarImageFound;

  int? similarSubmissionId;

  double similarityScore;

  double activityRelevanceScore;

  String matchedLabels;

  String decision;

  String reason;

  String modelVersion;

  DateTime analyzedAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [AIVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AIVerificationResult copyWith({
    int? id,
    int? submissionId,
    String? sha256Hash,
    String? perceptualHash,
    bool? exactDuplicateFound,
    bool? similarImageFound,
    int? similarSubmissionId,
    double? similarityScore,
    double? activityRelevanceScore,
    String? matchedLabels,
    String? decision,
    String? reason,
    String? modelVersion,
    DateTime? analyzedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AIVerificationResult',
      if (id != null) 'id': id,
      'submissionId': submissionId,
      'sha256Hash': sha256Hash,
      'perceptualHash': perceptualHash,
      'exactDuplicateFound': exactDuplicateFound,
      'similarImageFound': similarImageFound,
      if (similarSubmissionId != null)
        'similarSubmissionId': similarSubmissionId,
      'similarityScore': similarityScore,
      'activityRelevanceScore': activityRelevanceScore,
      'matchedLabels': matchedLabels,
      'decision': decision,
      'reason': reason,
      'modelVersion': modelVersion,
      'analyzedAt': analyzedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AIVerificationResult',
      if (id != null) 'id': id,
      'submissionId': submissionId,
      'sha256Hash': sha256Hash,
      'perceptualHash': perceptualHash,
      'exactDuplicateFound': exactDuplicateFound,
      'similarImageFound': similarImageFound,
      if (similarSubmissionId != null)
        'similarSubmissionId': similarSubmissionId,
      'similarityScore': similarityScore,
      'activityRelevanceScore': activityRelevanceScore,
      'matchedLabels': matchedLabels,
      'decision': decision,
      'reason': reason,
      'modelVersion': modelVersion,
      'analyzedAt': analyzedAt.toJson(),
    };
  }

  static AIVerificationResultInclude include() {
    return AIVerificationResultInclude._();
  }

  static AIVerificationResultIncludeList includeList({
    _is.WhereExpressionBuilder<AIVerificationResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    AIVerificationResultInclude? include,
  }) {
    return AIVerificationResultIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AIVerificationResultImpl extends AIVerificationResult {
  _AIVerificationResultImpl({
    int? id,
    required int submissionId,
    required String sha256Hash,
    required String perceptualHash,
    bool? exactDuplicateFound,
    bool? similarImageFound,
    int? similarSubmissionId,
    double? similarityScore,
    double? activityRelevanceScore,
    required String matchedLabels,
    required String decision,
    required String reason,
    required String modelVersion,
    DateTime? analyzedAt,
  }) : super._(
         id: id,
         submissionId: submissionId,
         sha256Hash: sha256Hash,
         perceptualHash: perceptualHash,
         exactDuplicateFound: exactDuplicateFound,
         similarImageFound: similarImageFound,
         similarSubmissionId: similarSubmissionId,
         similarityScore: similarityScore,
         activityRelevanceScore: activityRelevanceScore,
         matchedLabels: matchedLabels,
         decision: decision,
         reason: reason,
         modelVersion: modelVersion,
         analyzedAt: analyzedAt,
       );

  /// Returns a shallow copy of this [AIVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AIVerificationResult copyWith({
    Object? id = _Undefined,
    int? submissionId,
    String? sha256Hash,
    String? perceptualHash,
    bool? exactDuplicateFound,
    bool? similarImageFound,
    Object? similarSubmissionId = _Undefined,
    double? similarityScore,
    double? activityRelevanceScore,
    String? matchedLabels,
    String? decision,
    String? reason,
    String? modelVersion,
    DateTime? analyzedAt,
  }) {
    return AIVerificationResult(
      id: id is int? ? id : this.id,
      submissionId: submissionId ?? this.submissionId,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      perceptualHash: perceptualHash ?? this.perceptualHash,
      exactDuplicateFound: exactDuplicateFound ?? this.exactDuplicateFound,
      similarImageFound: similarImageFound ?? this.similarImageFound,
      similarSubmissionId: similarSubmissionId is int?
          ? similarSubmissionId
          : this.similarSubmissionId,
      similarityScore: similarityScore ?? this.similarityScore,
      activityRelevanceScore:
          activityRelevanceScore ?? this.activityRelevanceScore,
      matchedLabels: matchedLabels ?? this.matchedLabels,
      decision: decision ?? this.decision,
      reason: reason ?? this.reason,
      modelVersion: modelVersion ?? this.modelVersion,
      analyzedAt: analyzedAt ?? this.analyzedAt,
    );
  }
}

class AIVerificationResultUpdateTable
    extends _is.UpdateTable<AIVerificationResultTable> {
  AIVerificationResultUpdateTable(super.table);

  _is.ColumnValue<int, int> submissionId(int value) => _is.ColumnValue(
    table.submissionId,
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

  _is.ColumnValue<bool, bool> exactDuplicateFound(bool value) =>
      _is.ColumnValue(
        table.exactDuplicateFound,
        value,
      );

  _is.ColumnValue<bool, bool> similarImageFound(bool value) => _is.ColumnValue(
    table.similarImageFound,
    value,
  );

  _is.ColumnValue<int, int> similarSubmissionId(int? value) => _is.ColumnValue(
    table.similarSubmissionId,
    value,
  );

  _is.ColumnValue<double, double> similarityScore(double value) =>
      _is.ColumnValue(
        table.similarityScore,
        value,
      );

  _is.ColumnValue<double, double> activityRelevanceScore(double value) =>
      _is.ColumnValue(
        table.activityRelevanceScore,
        value,
      );

  _is.ColumnValue<String, String> matchedLabels(String value) =>
      _is.ColumnValue(
        table.matchedLabels,
        value,
      );

  _is.ColumnValue<String, String> decision(String value) => _is.ColumnValue(
    table.decision,
    value,
  );

  _is.ColumnValue<String, String> reason(String value) => _is.ColumnValue(
    table.reason,
    value,
  );

  _is.ColumnValue<String, String> modelVersion(String value) => _is.ColumnValue(
    table.modelVersion,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> analyzedAt(DateTime value) =>
      _is.ColumnValue(
        table.analyzedAt,
        value,
      );
}

class AIVerificationResultTable extends _is.Table<int?> {
  AIVerificationResultTable({super.tableRelation})
    : super(tableName: 'ai_verification_result') {
    updateTable = AIVerificationResultUpdateTable(this);
    submissionId = _is.ColumnInt(
      'submissionId',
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
    exactDuplicateFound = _is.ColumnBool(
      'exactDuplicateFound',
      this,
      hasDefault: true,
    );
    similarImageFound = _is.ColumnBool(
      'similarImageFound',
      this,
      hasDefault: true,
    );
    similarSubmissionId = _is.ColumnInt(
      'similarSubmissionId',
      this,
    );
    similarityScore = _is.ColumnDouble(
      'similarityScore',
      this,
      hasDefault: true,
    );
    activityRelevanceScore = _is.ColumnDouble(
      'activityRelevanceScore',
      this,
      hasDefault: true,
    );
    matchedLabels = _is.ColumnString(
      'matchedLabels',
      this,
    );
    decision = _is.ColumnString(
      'decision',
      this,
    );
    reason = _is.ColumnString(
      'reason',
      this,
    );
    modelVersion = _is.ColumnString(
      'modelVersion',
      this,
    );
    analyzedAt = _is.ColumnDateTime(
      'analyzedAt',
      this,
      hasDefault: true,
    );
  }

  late final AIVerificationResultUpdateTable updateTable;

  late final _is.ColumnInt submissionId;

  late final _is.ColumnString sha256Hash;

  late final _is.ColumnString perceptualHash;

  late final _is.ColumnBool exactDuplicateFound;

  late final _is.ColumnBool similarImageFound;

  late final _is.ColumnInt similarSubmissionId;

  late final _is.ColumnDouble similarityScore;

  late final _is.ColumnDouble activityRelevanceScore;

  late final _is.ColumnString matchedLabels;

  late final _is.ColumnString decision;

  late final _is.ColumnString reason;

  late final _is.ColumnString modelVersion;

  late final _is.ColumnDateTime analyzedAt;

  @override
  List<_is.Column> get columns => [
    id,
    submissionId,
    sha256Hash,
    perceptualHash,
    exactDuplicateFound,
    similarImageFound,
    similarSubmissionId,
    similarityScore,
    activityRelevanceScore,
    matchedLabels,
    decision,
    reason,
    modelVersion,
    analyzedAt,
  ];
}

class AIVerificationResultInclude extends _is.IncludeObject {
  AIVerificationResultInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => AIVerificationResult.t;
}

class AIVerificationResultIncludeList extends _is.IncludeList {
  AIVerificationResultIncludeList._({
    _is.WhereExpressionBuilder<AIVerificationResultTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AIVerificationResult.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => AIVerificationResult.t;
}

class AIVerificationResultRepository {
  const AIVerificationResultRepository._();

  /// Returns a list of [AIVerificationResult]s matching the given query parameters.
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
  Future<List<AIVerificationResult>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIVerificationResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AIVerificationResult>(
      where: where?.call(AIVerificationResult.t),
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [AIVerificationResult]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `AIVerificationResult.t`.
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
  _ida.Stream<List<AIVerificationResult>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIVerificationResultTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<AIVerificationResult>(
      where: where?.call(AIVerificationResult.t),
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [AIVerificationResult] matching the given query parameters.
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
  Future<AIVerificationResult?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIVerificationResultTable>? where,
    int? offset,
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AIVerificationResult>(
      where: where?.call(AIVerificationResult.t),
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AIVerificationResult] by its [id] or null if no such row exists.
  Future<AIVerificationResult?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AIVerificationResult>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AIVerificationResult]s in the list and returns the inserted rows.
  ///
  /// The returned [AIVerificationResult]s will have their `id` fields set.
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
  Future<List<AIVerificationResult>> insert(
    _is.DatabaseSession session,
    List<AIVerificationResult> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<AIVerificationResult>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [AIVerificationResult] and returns the inserted row.
  ///
  /// The returned [AIVerificationResult] will have its `id` field set.
  Future<AIVerificationResult> insertRow(
    _is.DatabaseSession session,
    AIVerificationResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<AIVerificationResult>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [AIVerificationResult]s in the list and returns the resulting rows.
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
  /// The returned [AIVerificationResult]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AIVerificationResult>> upsert(
    _is.DatabaseSession session,
    List<AIVerificationResult> rows, {
    required _is.ColumnSelections<AIVerificationResultTable> conflictColumns,
    _is.ColumnSelections<AIVerificationResultTable>? updateColumns,
    _is.WhereExpressionBuilder<AIVerificationResultTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<AIVerificationResult>(
      rows,
      conflictColumns: conflictColumns(AIVerificationResult.t),
      updateColumns: updateColumns?.call(AIVerificationResult.t),
      updateWhere: updateWhere?.call(AIVerificationResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [AIVerificationResult] and returns the resulting row.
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
  /// The returned [AIVerificationResult] will have its `id` field set.
  Future<AIVerificationResult?> upsertRow(
    _is.DatabaseSession session,
    AIVerificationResult row, {
    required _is.ColumnSelections<AIVerificationResultTable> conflictColumns,
    _is.ColumnSelections<AIVerificationResultTable>? updateColumns,
    _is.WhereExpressionBuilder<AIVerificationResultTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<AIVerificationResult>(
      row,
      conflictColumns: conflictColumns(AIVerificationResult.t),
      updateColumns: updateColumns?.call(AIVerificationResult.t),
      updateWhere: updateWhere?.call(AIVerificationResult.t),
      transaction: transaction,
    );
  }

  /// Updates all [AIVerificationResult]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AIVerificationResult>> update(
    _is.DatabaseSession session,
    List<AIVerificationResult> rows, {
    _is.ColumnSelections<AIVerificationResultTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<AIVerificationResult>(
      rows,
      columns: columns?.call(AIVerificationResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [AIVerificationResult]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AIVerificationResult> updateRow(
    _is.DatabaseSession session,
    AIVerificationResult row, {
    _is.ColumnSelections<AIVerificationResultTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<AIVerificationResult>(
      row,
      columns: columns?.call(AIVerificationResult.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AIVerificationResult] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AIVerificationResult?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<AIVerificationResultUpdateTable>
    columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<AIVerificationResult>(
      id,
      columnValues: columnValues(AIVerificationResult.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AIVerificationResult]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<AIVerificationResult>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<AIVerificationResultUpdateTable>
    columnValues,
    required _is.WhereExpressionBuilder<AIVerificationResultTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<AIVerificationResult>(
      columnValues: columnValues(AIVerificationResult.t.updateTable),
      where: where(AIVerificationResult.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [AIVerificationResult]s in the list and returns the deleted rows.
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
  Future<List<AIVerificationResult>> delete(
    _is.DatabaseSession session,
    List<AIVerificationResult> rows, {
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<AIVerificationResult>(
      rows,
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [AIVerificationResult].
  Future<AIVerificationResult> deleteRow(
    _is.DatabaseSession session,
    AIVerificationResult row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AIVerificationResult>(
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
  Future<List<AIVerificationResult>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AIVerificationResultTable> where,
    _is.OrderByBuilder<AIVerificationResultTable>? orderBy,
    _is.OrderByListBuilder<AIVerificationResultTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<AIVerificationResult>(
      where: where(AIVerificationResult.t),
      orderBy: orderBy?.call(AIVerificationResult.t),
      orderByList: orderByList?.call(AIVerificationResult.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<AIVerificationResultTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<AIVerificationResult>(
      where: where?.call(AIVerificationResult.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AIVerificationResult] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<AIVerificationResultTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AIVerificationResult>(
      where: where(AIVerificationResult.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

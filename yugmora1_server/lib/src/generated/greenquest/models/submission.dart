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
import '../../greenquest/models/submission_status.dart' as _i8b1kjbq;

abstract class Submission
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  Submission._({
    this.id,
    required this.authUserId,
    required this.userProfileId,
    required this.challengeId,
    required this.imageStoragePath,
    this.imageUrl,
    this.description,
    this.locationLabel,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    this.rewardedAt,
    bool? isPublicConsent,
    this.aiConfidence,
    this.aiReason,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    this.reviewedAt,
    this.reviewerNote,
  }) : status = status ?? _i8b1kjbq.SubmissionStatus.pending,
       xpAwarded = xpAwarded ?? 0,
       isPublicConsent = isPublicConsent ?? false,
       isFlaggedDuplicate = isFlaggedDuplicate ?? false,
       isFlaggedSimilar = isFlaggedSimilar ?? false,
       submittedAt = submittedAt ?? DateTime.now();

  factory Submission({
    int? id,
    required _is.UuidValue authUserId,
    required int userProfileId,
    required int challengeId,
    required String imageStoragePath,
    String? imageUrl,
    String? description,
    String? locationLabel,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    DateTime? rewardedAt,
    bool? isPublicConsent,
    double? aiConfidence,
    String? aiReason,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    DateTime? reviewedAt,
    String? reviewerNote,
  }) = _SubmissionImpl;

  factory Submission.fromJson(Map<String, dynamic> jsonSerialization) {
    return Submission(
      id: jsonSerialization['id'] as int?,
      authUserId: _is.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      userProfileId: jsonSerialization['userProfileId'] as int,
      challengeId: jsonSerialization['challengeId'] as int,
      imageStoragePath: jsonSerialization['imageStoragePath'] as String,
      imageUrl: jsonSerialization['imageUrl'] as String?,
      description: jsonSerialization['description'] as String?,
      locationLabel: jsonSerialization['locationLabel'] as String?,
      status: jsonSerialization['status'] == null
          ? null
          : _i8b1kjbq.SubmissionStatus.fromJson(
              (jsonSerialization['status'] as String),
            ),
      xpAwarded: jsonSerialization['xpAwarded'] as int?,
      rewardedAt: jsonSerialization['rewardedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['rewardedAt']),
      isPublicConsent: jsonSerialization['isPublicConsent'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isPublicConsent'],
            ),
      aiConfidence: (jsonSerialization['aiConfidence'] as num?)?.toDouble(),
      aiReason: jsonSerialization['aiReason'] as String?,
      isFlaggedDuplicate: jsonSerialization['isFlaggedDuplicate'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isFlaggedDuplicate'],
            ),
      isFlaggedSimilar: jsonSerialization['isFlaggedSimilar'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(
              jsonSerialization['isFlaggedSimilar'],
            ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['reviewedAt']),
      reviewerNote: jsonSerialization['reviewerNote'] as String?,
    );
  }

  static final t = SubmissionTable();

  static const db = SubmissionRepository._();

  @override
  int? id;

  _is.UuidValue authUserId;

  int userProfileId;

  int challengeId;

  String imageStoragePath;

  String? imageUrl;

  String? description;

  String? locationLabel;

  _i8b1kjbq.SubmissionStatus status;

  int xpAwarded;

  DateTime? rewardedAt;

  bool isPublicConsent;

  double? aiConfidence;

  String? aiReason;

  bool isFlaggedDuplicate;

  bool isFlaggedSimilar;

  DateTime submittedAt;

  DateTime? reviewedAt;

  String? reviewerNote;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [Submission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  Submission copyWith({
    int? id,
    _is.UuidValue? authUserId,
    int? userProfileId,
    int? challengeId,
    String? imageStoragePath,
    String? imageUrl,
    String? description,
    String? locationLabel,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    DateTime? rewardedAt = const _is.$UndefinedDateTime(),
    bool? isPublicConsent,
    double? aiConfidence,
    String? aiReason,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
    String? reviewerNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Submission',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'userProfileId': userProfileId,
      'challengeId': challengeId,
      'imageStoragePath': imageStoragePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (description != null) 'description': description,
      if (locationLabel != null) 'locationLabel': locationLabel,
      'status': status.toJson(),
      'xpAwarded': xpAwarded,
      if (rewardedAt != null) 'rewardedAt': rewardedAt?.toJson(),
      'isPublicConsent': isPublicConsent,
      if (aiConfidence != null) 'aiConfidence': aiConfidence,
      if (aiReason != null) 'aiReason': aiReason,
      'isFlaggedDuplicate': isFlaggedDuplicate,
      'isFlaggedSimilar': isFlaggedSimilar,
      'submittedAt': submittedAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      if (reviewerNote != null) 'reviewerNote': reviewerNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Submission',
      if (id != null) 'id': id,
      'authUserId': authUserId.toJson(),
      'userProfileId': userProfileId,
      'challengeId': challengeId,
      'imageStoragePath': imageStoragePath,
      if (imageUrl != null) 'imageUrl': imageUrl,
      if (description != null) 'description': description,
      if (locationLabel != null) 'locationLabel': locationLabel,
      'status': status.toJson(),
      'xpAwarded': xpAwarded,
      if (rewardedAt != null) 'rewardedAt': rewardedAt?.toJson(),
      'isPublicConsent': isPublicConsent,
      if (aiConfidence != null) 'aiConfidence': aiConfidence,
      if (aiReason != null) 'aiReason': aiReason,
      'isFlaggedDuplicate': isFlaggedDuplicate,
      'isFlaggedSimilar': isFlaggedSimilar,
      'submittedAt': submittedAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      if (reviewerNote != null) 'reviewerNote': reviewerNote,
    };
  }

  static SubmissionInclude include() {
    return SubmissionInclude._();
  }

  static SubmissionIncludeList includeList({
    _is.WhereExpressionBuilder<SubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    SubmissionInclude? include,
  }) {
    return SubmissionIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubmissionImpl extends Submission {
  _SubmissionImpl({
    int? id,
    required _is.UuidValue authUserId,
    required int userProfileId,
    required int challengeId,
    required String imageStoragePath,
    String? imageUrl,
    String? description,
    String? locationLabel,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    DateTime? rewardedAt,
    bool? isPublicConsent,
    double? aiConfidence,
    String? aiReason,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    DateTime? reviewedAt,
    String? reviewerNote,
  }) : super._(
         id: id,
         authUserId: authUserId,
         userProfileId: userProfileId,
         challengeId: challengeId,
         imageStoragePath: imageStoragePath,
         imageUrl: imageUrl,
         description: description,
         locationLabel: locationLabel,
         status: status,
         xpAwarded: xpAwarded,
         rewardedAt: rewardedAt,
         isPublicConsent: isPublicConsent,
         aiConfidence: aiConfidence,
         aiReason: aiReason,
         isFlaggedDuplicate: isFlaggedDuplicate,
         isFlaggedSimilar: isFlaggedSimilar,
         submittedAt: submittedAt,
         reviewedAt: reviewedAt,
         reviewerNote: reviewerNote,
       );

  /// Returns a shallow copy of this [Submission]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  Submission copyWith({
    Object? id = _Undefined,
    _is.UuidValue? authUserId,
    int? userProfileId,
    int? challengeId,
    String? imageStoragePath,
    Object? imageUrl = _Undefined,
    Object? description = _Undefined,
    Object? locationLabel = _Undefined,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    DateTime? rewardedAt = const _is.$UndefinedDateTime(),
    bool? isPublicConsent,
    Object? aiConfidence = _Undefined,
    Object? aiReason = _Undefined,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    DateTime? reviewedAt = const _is.$UndefinedDateTime(),
    Object? reviewerNote = _Undefined,
  }) {
    return Submission(
      id: id is int? ? id : this.id,
      authUserId: authUserId ?? this.authUserId,
      userProfileId: userProfileId ?? this.userProfileId,
      challengeId: challengeId ?? this.challengeId,
      imageStoragePath: imageStoragePath ?? this.imageStoragePath,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      description: description is String? ? description : this.description,
      locationLabel: locationLabel is String?
          ? locationLabel
          : this.locationLabel,
      status: status ?? this.status,
      xpAwarded: xpAwarded ?? this.xpAwarded,
      rewardedAt: rewardedAt is _is.UndefinedSentinel
          ? this.rewardedAt
          : rewardedAt,
      isPublicConsent: isPublicConsent ?? this.isPublicConsent,
      aiConfidence: aiConfidence is double? ? aiConfidence : this.aiConfidence,
      aiReason: aiReason is String? ? aiReason : this.aiReason,
      isFlaggedDuplicate: isFlaggedDuplicate ?? this.isFlaggedDuplicate,
      isFlaggedSimilar: isFlaggedSimilar ?? this.isFlaggedSimilar,
      submittedAt: submittedAt ?? this.submittedAt,
      reviewedAt: reviewedAt is _is.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
      reviewerNote: reviewerNote is String? ? reviewerNote : this.reviewerNote,
    );
  }
}

class SubmissionUpdateTable extends _is.UpdateTable<SubmissionTable> {
  SubmissionUpdateTable(super.table);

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

  _is.ColumnValue<int, int> challengeId(int value) => _is.ColumnValue(
    table.challengeId,
    value,
  );

  _is.ColumnValue<String, String> imageStoragePath(String value) =>
      _is.ColumnValue(
        table.imageStoragePath,
        value,
      );

  _is.ColumnValue<String, String> imageUrl(String? value) => _is.ColumnValue(
    table.imageUrl,
    value,
  );

  _is.ColumnValue<String, String> description(String? value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> locationLabel(String? value) =>
      _is.ColumnValue(
        table.locationLabel,
        value,
      );

  _is.ColumnValue<_i8b1kjbq.SubmissionStatus, _i8b1kjbq.SubmissionStatus>
  status(_i8b1kjbq.SubmissionStatus value) => _is.ColumnValue(
    table.status,
    value,
  );

  _is.ColumnValue<int, int> xpAwarded(int value) => _is.ColumnValue(
    table.xpAwarded,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> rewardedAt(DateTime? value) =>
      _is.ColumnValue(
        table.rewardedAt,
        value,
      );

  _is.ColumnValue<bool, bool> isPublicConsent(bool value) => _is.ColumnValue(
    table.isPublicConsent,
    value,
  );

  _is.ColumnValue<double, double> aiConfidence(double? value) =>
      _is.ColumnValue(
        table.aiConfidence,
        value,
      );

  _is.ColumnValue<String, String> aiReason(String? value) => _is.ColumnValue(
    table.aiReason,
    value,
  );

  _is.ColumnValue<bool, bool> isFlaggedDuplicate(bool value) => _is.ColumnValue(
    table.isFlaggedDuplicate,
    value,
  );

  _is.ColumnValue<bool, bool> isFlaggedSimilar(bool value) => _is.ColumnValue(
    table.isFlaggedSimilar,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> submittedAt(DateTime value) =>
      _is.ColumnValue(
        table.submittedAt,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> reviewedAt(DateTime? value) =>
      _is.ColumnValue(
        table.reviewedAt,
        value,
      );

  _is.ColumnValue<String, String> reviewerNote(String? value) =>
      _is.ColumnValue(
        table.reviewerNote,
        value,
      );
}

class SubmissionTable extends _is.Table<int?> {
  SubmissionTable({super.tableRelation}) : super(tableName: 'submission') {
    updateTable = SubmissionUpdateTable(this);
    authUserId = _is.ColumnUuid(
      'authUserId',
      this,
    );
    userProfileId = _is.ColumnInt(
      'userProfileId',
      this,
    );
    challengeId = _is.ColumnInt(
      'challengeId',
      this,
    );
    imageStoragePath = _is.ColumnString(
      'imageStoragePath',
      this,
    );
    imageUrl = _is.ColumnString(
      'imageUrl',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    locationLabel = _is.ColumnString(
      'locationLabel',
      this,
    );
    status = _is.ColumnEnum(
      'status',
      this,
      _is.EnumSerialization.byName,
      hasDefault: true,
    );
    xpAwarded = _is.ColumnInt(
      'xpAwarded',
      this,
      hasDefault: true,
    );
    rewardedAt = _is.ColumnDateTime(
      'rewardedAt',
      this,
    );
    isPublicConsent = _is.ColumnBool(
      'isPublicConsent',
      this,
      hasDefault: true,
    );
    aiConfidence = _is.ColumnDouble(
      'aiConfidence',
      this,
    );
    aiReason = _is.ColumnString(
      'aiReason',
      this,
    );
    isFlaggedDuplicate = _is.ColumnBool(
      'isFlaggedDuplicate',
      this,
      hasDefault: true,
    );
    isFlaggedSimilar = _is.ColumnBool(
      'isFlaggedSimilar',
      this,
      hasDefault: true,
    );
    submittedAt = _is.ColumnDateTime(
      'submittedAt',
      this,
      hasDefault: true,
    );
    reviewedAt = _is.ColumnDateTime(
      'reviewedAt',
      this,
    );
    reviewerNote = _is.ColumnString(
      'reviewerNote',
      this,
    );
  }

  late final SubmissionUpdateTable updateTable;

  late final _is.ColumnUuid authUserId;

  late final _is.ColumnInt userProfileId;

  late final _is.ColumnInt challengeId;

  late final _is.ColumnString imageStoragePath;

  late final _is.ColumnString imageUrl;

  late final _is.ColumnString description;

  late final _is.ColumnString locationLabel;

  late final _is.ColumnEnum<_i8b1kjbq.SubmissionStatus> status;

  late final _is.ColumnInt xpAwarded;

  late final _is.ColumnDateTime rewardedAt;

  late final _is.ColumnBool isPublicConsent;

  late final _is.ColumnDouble aiConfidence;

  late final _is.ColumnString aiReason;

  late final _is.ColumnBool isFlaggedDuplicate;

  late final _is.ColumnBool isFlaggedSimilar;

  late final _is.ColumnDateTime submittedAt;

  late final _is.ColumnDateTime reviewedAt;

  late final _is.ColumnString reviewerNote;

  @override
  List<_is.Column> get columns => [
    id,
    authUserId,
    userProfileId,
    challengeId,
    imageStoragePath,
    imageUrl,
    description,
    locationLabel,
    status,
    xpAwarded,
    rewardedAt,
    isPublicConsent,
    aiConfidence,
    aiReason,
    isFlaggedDuplicate,
    isFlaggedSimilar,
    submittedAt,
    reviewedAt,
    reviewerNote,
  ];
}

class SubmissionInclude extends _is.IncludeObject {
  SubmissionInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => Submission.t;
}

class SubmissionIncludeList extends _is.IncludeList {
  SubmissionIncludeList._({
    _is.WhereExpressionBuilder<SubmissionTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Submission.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => Submission.t;
}

class SubmissionRepository {
  const SubmissionRepository._();

  /// Returns a list of [Submission]s matching the given query parameters.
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
  Future<List<Submission>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Submission>(
      where: where?.call(Submission.t),
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [Submission]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `Submission.t`.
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
  _ida.Stream<List<Submission>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SubmissionTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<Submission>(
      where: where?.call(Submission.t),
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [Submission] matching the given query parameters.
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
  Future<Submission?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SubmissionTable>? where,
    int? offset,
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Submission>(
      where: where?.call(Submission.t),
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Submission] by its [id] or null if no such row exists.
  Future<Submission?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Submission>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Submission]s in the list and returns the inserted rows.
  ///
  /// The returned [Submission]s will have their `id` fields set.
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
  Future<List<Submission>> insert(
    _is.DatabaseSession session,
    List<Submission> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<Submission>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [Submission] and returns the inserted row.
  ///
  /// The returned [Submission] will have its `id` field set.
  Future<Submission> insertRow(
    _is.DatabaseSession session,
    Submission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<Submission>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [Submission]s in the list and returns the resulting rows.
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
  /// The returned [Submission]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Submission>> upsert(
    _is.DatabaseSession session,
    List<Submission> rows, {
    required _is.ColumnSelections<SubmissionTable> conflictColumns,
    _is.ColumnSelections<SubmissionTable>? updateColumns,
    _is.WhereExpressionBuilder<SubmissionTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<Submission>(
      rows,
      conflictColumns: conflictColumns(Submission.t),
      updateColumns: updateColumns?.call(Submission.t),
      updateWhere: updateWhere?.call(Submission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [Submission] and returns the resulting row.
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
  /// The returned [Submission] will have its `id` field set.
  Future<Submission?> upsertRow(
    _is.DatabaseSession session,
    Submission row, {
    required _is.ColumnSelections<SubmissionTable> conflictColumns,
    _is.ColumnSelections<SubmissionTable>? updateColumns,
    _is.WhereExpressionBuilder<SubmissionTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<Submission>(
      row,
      conflictColumns: conflictColumns(Submission.t),
      updateColumns: updateColumns?.call(Submission.t),
      updateWhere: updateWhere?.call(Submission.t),
      transaction: transaction,
    );
  }

  /// Updates all [Submission]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Submission>> update(
    _is.DatabaseSession session,
    List<Submission> rows, {
    _is.ColumnSelections<SubmissionTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<Submission>(
      rows,
      columns: columns?.call(Submission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [Submission]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Submission> updateRow(
    _is.DatabaseSession session,
    Submission row, {
    _is.ColumnSelections<SubmissionTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<Submission>(
      row,
      columns: columns?.call(Submission.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Submission] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Submission?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<SubmissionUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<Submission>(
      id,
      columnValues: columnValues(Submission.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Submission]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<Submission>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<SubmissionUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<SubmissionTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<Submission>(
      columnValues: columnValues(Submission.t.updateTable),
      where: where(Submission.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [Submission]s in the list and returns the deleted rows.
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
  Future<List<Submission>> delete(
    _is.DatabaseSession session,
    List<Submission> rows, {
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<Submission>(
      rows,
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [Submission].
  Future<Submission> deleteRow(
    _is.DatabaseSession session,
    Submission row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Submission>(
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
  Future<List<Submission>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SubmissionTable> where,
    _is.OrderByBuilder<SubmissionTable>? orderBy,
    _is.OrderByListBuilder<SubmissionTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<Submission>(
      where: where(Submission.t),
      orderBy: orderBy?.call(Submission.t),
      orderByList: orderByList?.call(Submission.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<SubmissionTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<Submission>(
      where: where?.call(Submission.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Submission] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<SubmissionTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Submission>(
      where: where(Submission.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

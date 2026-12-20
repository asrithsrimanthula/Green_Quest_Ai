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
import '../../greenquest/models/submission_status.dart' as _i8b1kjbq;

abstract class Submission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
    required _isc.UuidValue authUserId,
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
      authUserId: _isc.UuidValueJsonExtension.fromJson(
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['rewardedAt'],
            ),
      isPublicConsent: jsonSerialization['isPublicConsent'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isPublicConsent'],
            ),
      aiConfidence: (jsonSerialization['aiConfidence'] as num?)?.toDouble(),
      aiReason: jsonSerialization['aiReason'] as String?,
      isFlaggedDuplicate: jsonSerialization['isFlaggedDuplicate'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isFlaggedDuplicate'],
            ),
      isFlaggedSimilar: jsonSerialization['isFlaggedSimilar'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isFlaggedSimilar'],
            ),
      submittedAt: jsonSerialization['submittedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['submittedAt'],
            ),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reviewedAt'],
            ),
      reviewerNote: jsonSerialization['reviewerNote'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  _isc.UuidValue authUserId;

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

  /// Returns a shallow copy of this [Submission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Submission copyWith({
    int? id,
    _isc.UuidValue? authUserId,
    int? userProfileId,
    int? challengeId,
    String? imageStoragePath,
    String? imageUrl,
    String? description,
    String? locationLabel,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    DateTime? rewardedAt = const _isc.$UndefinedDateTime(),
    bool? isPublicConsent,
    double? aiConfidence,
    String? aiReason,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SubmissionImpl extends Submission {
  _SubmissionImpl({
    int? id,
    required _isc.UuidValue authUserId,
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
  @_isc.useResult
  @override
  Submission copyWith({
    Object? id = _Undefined,
    _isc.UuidValue? authUserId,
    int? userProfileId,
    int? challengeId,
    String? imageStoragePath,
    Object? imageUrl = _Undefined,
    Object? description = _Undefined,
    Object? locationLabel = _Undefined,
    _i8b1kjbq.SubmissionStatus? status,
    int? xpAwarded,
    DateTime? rewardedAt = const _isc.$UndefinedDateTime(),
    bool? isPublicConsent,
    Object? aiConfidence = _Undefined,
    Object? aiReason = _Undefined,
    bool? isFlaggedDuplicate,
    bool? isFlaggedSimilar,
    DateTime? submittedAt,
    DateTime? reviewedAt = const _isc.$UndefinedDateTime(),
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
      rewardedAt: rewardedAt is _isc.UndefinedSentinel
          ? this.rewardedAt
          : rewardedAt,
      isPublicConsent: isPublicConsent ?? this.isPublicConsent,
      aiConfidence: aiConfidence is double? ? aiConfidence : this.aiConfidence,
      aiReason: aiReason is String? ? aiReason : this.aiReason,
      isFlaggedDuplicate: isFlaggedDuplicate ?? this.isFlaggedDuplicate,
      isFlaggedSimilar: isFlaggedSimilar ?? this.isFlaggedSimilar,
      submittedAt: submittedAt ?? this.submittedAt,
      reviewedAt: reviewedAt is _isc.UndefinedSentinel
          ? this.reviewedAt
          : reviewedAt,
      reviewerNote: reviewerNote is String? ? reviewerNote : this.reviewerNote,
    );
  }
}

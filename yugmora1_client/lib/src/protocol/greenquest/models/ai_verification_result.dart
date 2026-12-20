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

abstract class AIVerificationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['exactDuplicateFound'],
            ),
      similarImageFound: jsonSerialization['similarImageFound'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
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
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['analyzedAt'],
            ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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

  /// Returns a shallow copy of this [AIVerificationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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

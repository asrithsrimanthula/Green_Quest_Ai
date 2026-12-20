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
import '../../greenquest/models/challenge_difficulty.dart' as _ilhoa8kd;
import '../../greenquest/models/challenge_frequency.dart' as _ixx83gt0;

abstract class Challenge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Challenge._({
    this.id,
    required this.slug,
    required this.title,
    required this.categoryId,
    required this.categoryName,
    required this.description,
    required this.instructions,
    required this.objective,
    required this.difficulty,
    required this.xpReward,
    required this.estimatedMinutes,
    required this.requiredEvidence,
    required this.guidelines,
    _ixx83gt0.ChallengeFrequency? frequency,
    this.sampleImageUrl,
    required this.verificationKeywords,
    bool? isActive,
    bool? isFeatured,
    int? completionCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : frequency = frequency ?? _ixx83gt0.ChallengeFrequency.standard,
       isActive = isActive ?? true,
       isFeatured = isFeatured ?? false,
       completionCount = completionCount ?? 0,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Challenge({
    int? id,
    required String slug,
    required String title,
    required int categoryId,
    required String categoryName,
    required String description,
    required String instructions,
    required String objective,
    required _ilhoa8kd.ChallengeDifficulty difficulty,
    required int xpReward,
    required int estimatedMinutes,
    required String requiredEvidence,
    required String guidelines,
    _ixx83gt0.ChallengeFrequency? frequency,
    String? sampleImageUrl,
    required String verificationKeywords,
    bool? isActive,
    bool? isFeatured,
    int? completionCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _ChallengeImpl;

  factory Challenge.fromJson(Map<String, dynamic> jsonSerialization) {
    return Challenge(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      title: jsonSerialization['title'] as String,
      categoryId: jsonSerialization['categoryId'] as int,
      categoryName: jsonSerialization['categoryName'] as String,
      description: jsonSerialization['description'] as String,
      instructions: jsonSerialization['instructions'] as String,
      objective: jsonSerialization['objective'] as String,
      difficulty: _ilhoa8kd.ChallengeDifficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      xpReward: jsonSerialization['xpReward'] as int,
      estimatedMinutes: jsonSerialization['estimatedMinutes'] as int,
      requiredEvidence: jsonSerialization['requiredEvidence'] as String,
      guidelines: jsonSerialization['guidelines'] as String,
      frequency: jsonSerialization['frequency'] == null
          ? null
          : _ixx83gt0.ChallengeFrequency.fromJson(
              (jsonSerialization['frequency'] as String),
            ),
      sampleImageUrl: jsonSerialization['sampleImageUrl'] as String?,
      verificationKeywords: jsonSerialization['verificationKeywords'] as String,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
      isFeatured: jsonSerialization['isFeatured'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isFeatured']),
      completionCount: jsonSerialization['completionCount'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String title;

  int categoryId;

  String categoryName;

  String description;

  String instructions;

  String objective;

  _ilhoa8kd.ChallengeDifficulty difficulty;

  int xpReward;

  int estimatedMinutes;

  String requiredEvidence;

  String guidelines;

  _ixx83gt0.ChallengeFrequency frequency;

  String? sampleImageUrl;

  String verificationKeywords;

  bool isActive;

  bool isFeatured;

  int completionCount;

  DateTime createdAt;

  DateTime updatedAt;

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Challenge copyWith({
    int? id,
    String? slug,
    String? title,
    int? categoryId,
    String? categoryName,
    String? description,
    String? instructions,
    String? objective,
    _ilhoa8kd.ChallengeDifficulty? difficulty,
    int? xpReward,
    int? estimatedMinutes,
    String? requiredEvidence,
    String? guidelines,
    _ixx83gt0.ChallengeFrequency? frequency,
    String? sampleImageUrl,
    String? verificationKeywords,
    bool? isActive,
    bool? isFeatured,
    int? completionCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'description': description,
      'instructions': instructions,
      'objective': objective,
      'difficulty': difficulty.toJson(),
      'xpReward': xpReward,
      'estimatedMinutes': estimatedMinutes,
      'requiredEvidence': requiredEvidence,
      'guidelines': guidelines,
      'frequency': frequency.toJson(),
      if (sampleImageUrl != null) 'sampleImageUrl': sampleImageUrl,
      'verificationKeywords': verificationKeywords,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'completionCount': completionCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Challenge',
      if (id != null) 'id': id,
      'slug': slug,
      'title': title,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'description': description,
      'instructions': instructions,
      'objective': objective,
      'difficulty': difficulty.toJson(),
      'xpReward': xpReward,
      'estimatedMinutes': estimatedMinutes,
      'requiredEvidence': requiredEvidence,
      'guidelines': guidelines,
      'frequency': frequency.toJson(),
      if (sampleImageUrl != null) 'sampleImageUrl': sampleImageUrl,
      'verificationKeywords': verificationKeywords,
      'isActive': isActive,
      'isFeatured': isFeatured,
      'completionCount': completionCount,
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeImpl extends Challenge {
  _ChallengeImpl({
    int? id,
    required String slug,
    required String title,
    required int categoryId,
    required String categoryName,
    required String description,
    required String instructions,
    required String objective,
    required _ilhoa8kd.ChallengeDifficulty difficulty,
    required int xpReward,
    required int estimatedMinutes,
    required String requiredEvidence,
    required String guidelines,
    _ixx83gt0.ChallengeFrequency? frequency,
    String? sampleImageUrl,
    required String verificationKeywords,
    bool? isActive,
    bool? isFeatured,
    int? completionCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         slug: slug,
         title: title,
         categoryId: categoryId,
         categoryName: categoryName,
         description: description,
         instructions: instructions,
         objective: objective,
         difficulty: difficulty,
         xpReward: xpReward,
         estimatedMinutes: estimatedMinutes,
         requiredEvidence: requiredEvidence,
         guidelines: guidelines,
         frequency: frequency,
         sampleImageUrl: sampleImageUrl,
         verificationKeywords: verificationKeywords,
         isActive: isActive,
         isFeatured: isFeatured,
         completionCount: completionCount,
         createdAt: createdAt,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [Challenge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Challenge copyWith({
    Object? id = _Undefined,
    String? slug,
    String? title,
    int? categoryId,
    String? categoryName,
    String? description,
    String? instructions,
    String? objective,
    _ilhoa8kd.ChallengeDifficulty? difficulty,
    int? xpReward,
    int? estimatedMinutes,
    String? requiredEvidence,
    String? guidelines,
    _ixx83gt0.ChallengeFrequency? frequency,
    Object? sampleImageUrl = _Undefined,
    String? verificationKeywords,
    bool? isActive,
    bool? isFeatured,
    int? completionCount,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Challenge(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      title: title ?? this.title,
      categoryId: categoryId ?? this.categoryId,
      categoryName: categoryName ?? this.categoryName,
      description: description ?? this.description,
      instructions: instructions ?? this.instructions,
      objective: objective ?? this.objective,
      difficulty: difficulty ?? this.difficulty,
      xpReward: xpReward ?? this.xpReward,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
      requiredEvidence: requiredEvidence ?? this.requiredEvidence,
      guidelines: guidelines ?? this.guidelines,
      frequency: frequency ?? this.frequency,
      sampleImageUrl: sampleImageUrl is String?
          ? sampleImageUrl
          : this.sampleImageUrl,
      verificationKeywords: verificationKeywords ?? this.verificationKeywords,
      isActive: isActive ?? this.isActive,
      isFeatured: isFeatured ?? this.isFeatured,
      completionCount: completionCount ?? this.completionCount,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

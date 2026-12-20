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

abstract class PublicAchievementDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PublicAchievementDto._({
    required this.id,
    required this.title,
    required this.categoryName,
    required this.userDisplayName,
    this.avatarUrl,
    required this.xpEarned,
    required this.difficulty,
    required this.achievedAt,
    this.imageUrl,
    required this.badgeIconName,
    bool? isSampleExample,
    this.sampleTag,
  }) : isSampleExample = isSampleExample ?? false;

  factory PublicAchievementDto({
    required int id,
    required String title,
    required String categoryName,
    required String userDisplayName,
    String? avatarUrl,
    required int xpEarned,
    required _ilhoa8kd.ChallengeDifficulty difficulty,
    required DateTime achievedAt,
    String? imageUrl,
    required String badgeIconName,
    bool? isSampleExample,
    String? sampleTag,
  }) = _PublicAchievementDtoImpl;

  factory PublicAchievementDto.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PublicAchievementDto(
      id: jsonSerialization['id'] as int,
      title: jsonSerialization['title'] as String,
      categoryName: jsonSerialization['categoryName'] as String,
      userDisplayName: jsonSerialization['userDisplayName'] as String,
      avatarUrl: jsonSerialization['avatarUrl'] as String?,
      xpEarned: jsonSerialization['xpEarned'] as int,
      difficulty: _ilhoa8kd.ChallengeDifficulty.fromJson(
        (jsonSerialization['difficulty'] as String),
      ),
      achievedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['achievedAt'],
      ),
      imageUrl: jsonSerialization['imageUrl'] as String?,
      badgeIconName: jsonSerialization['badgeIconName'] as String,
      isSampleExample: jsonSerialization['isSampleExample'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isSampleExample'],
            ),
      sampleTag: jsonSerialization['sampleTag'] as String?,
    );
  }

  int id;

  String title;

  String categoryName;

  String userDisplayName;

  String? avatarUrl;

  int xpEarned;

  _ilhoa8kd.ChallengeDifficulty difficulty;

  DateTime achievedAt;

  String? imageUrl;

  String badgeIconName;

  bool isSampleExample;

  String? sampleTag;

  /// Returns a shallow copy of this [PublicAchievementDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PublicAchievementDto copyWith({
    int? id,
    String? title,
    String? categoryName,
    String? userDisplayName,
    String? avatarUrl,
    int? xpEarned,
    _ilhoa8kd.ChallengeDifficulty? difficulty,
    DateTime? achievedAt,
    String? imageUrl,
    String? badgeIconName,
    bool? isSampleExample,
    String? sampleTag,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PublicAchievementDto',
      'id': id,
      'title': title,
      'categoryName': categoryName,
      'userDisplayName': userDisplayName,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'xpEarned': xpEarned,
      'difficulty': difficulty.toJson(),
      'achievedAt': achievedAt.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'badgeIconName': badgeIconName,
      'isSampleExample': isSampleExample,
      if (sampleTag != null) 'sampleTag': sampleTag,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PublicAchievementDto',
      'id': id,
      'title': title,
      'categoryName': categoryName,
      'userDisplayName': userDisplayName,
      if (avatarUrl != null) 'avatarUrl': avatarUrl,
      'xpEarned': xpEarned,
      'difficulty': difficulty.toJson(),
      'achievedAt': achievedAt.toJson(),
      if (imageUrl != null) 'imageUrl': imageUrl,
      'badgeIconName': badgeIconName,
      'isSampleExample': isSampleExample,
      if (sampleTag != null) 'sampleTag': sampleTag,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _PublicAchievementDtoImpl extends PublicAchievementDto {
  _PublicAchievementDtoImpl({
    required int id,
    required String title,
    required String categoryName,
    required String userDisplayName,
    String? avatarUrl,
    required int xpEarned,
    required _ilhoa8kd.ChallengeDifficulty difficulty,
    required DateTime achievedAt,
    String? imageUrl,
    required String badgeIconName,
    bool? isSampleExample,
    String? sampleTag,
  }) : super._(
         id: id,
         title: title,
         categoryName: categoryName,
         userDisplayName: userDisplayName,
         avatarUrl: avatarUrl,
         xpEarned: xpEarned,
         difficulty: difficulty,
         achievedAt: achievedAt,
         imageUrl: imageUrl,
         badgeIconName: badgeIconName,
         isSampleExample: isSampleExample,
         sampleTag: sampleTag,
       );

  /// Returns a shallow copy of this [PublicAchievementDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PublicAchievementDto copyWith({
    int? id,
    String? title,
    String? categoryName,
    String? userDisplayName,
    Object? avatarUrl = _Undefined,
    int? xpEarned,
    _ilhoa8kd.ChallengeDifficulty? difficulty,
    DateTime? achievedAt,
    Object? imageUrl = _Undefined,
    String? badgeIconName,
    bool? isSampleExample,
    Object? sampleTag = _Undefined,
  }) {
    return PublicAchievementDto(
      id: id ?? this.id,
      title: title ?? this.title,
      categoryName: categoryName ?? this.categoryName,
      userDisplayName: userDisplayName ?? this.userDisplayName,
      avatarUrl: avatarUrl is String? ? avatarUrl : this.avatarUrl,
      xpEarned: xpEarned ?? this.xpEarned,
      difficulty: difficulty ?? this.difficulty,
      achievedAt: achievedAt ?? this.achievedAt,
      imageUrl: imageUrl is String? ? imageUrl : this.imageUrl,
      badgeIconName: badgeIconName ?? this.badgeIconName,
      isSampleExample: isSampleExample ?? this.isSampleExample,
      sampleTag: sampleTag is String? ? sampleTag : this.sampleTag,
    );
  }
}

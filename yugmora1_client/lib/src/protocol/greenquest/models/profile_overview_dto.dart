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
import 'package:yugmora1_client/src/protocol/protocol.dart' as _iba09wnt;
import '../../greenquest/models/badge_progress_dto.dart' as _ian6ah3x;
import '../../greenquest/models/submission_detail_dto.dart' as _iduay1ff;
import '../../greenquest/models/user_profile.dart' as _ip5sj9r7;
import '../../greenquest/models/xp_transaction.dart' as _is11l6zj;

abstract class ProfileOverviewDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ProfileOverviewDto._({
    required this.profile,
    required this.currentRank,
    required this.xpForNextLevel,
    required this.levelProgressRatio,
    required this.badges,
    required this.approvedGallery,
    required this.recentTransactions,
    required this.friendCount,
    bool? isSelf,
  }) : isSelf = isSelf ?? false;

  factory ProfileOverviewDto({
    required _ip5sj9r7.UserProfile profile,
    required int currentRank,
    required int xpForNextLevel,
    required double levelProgressRatio,
    required List<_ian6ah3x.BadgeProgressDto> badges,
    required List<_iduay1ff.SubmissionDetailDto> approvedGallery,
    required List<_is11l6zj.XPTransaction> recentTransactions,
    required int friendCount,
    bool? isSelf,
  }) = _ProfileOverviewDtoImpl;

  factory ProfileOverviewDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return ProfileOverviewDto(
      profile: _iba09wnt.Protocol().deserialize<_ip5sj9r7.UserProfile>(
        jsonSerialization['profile'],
      ),
      currentRank: jsonSerialization['currentRank'] as int,
      xpForNextLevel: jsonSerialization['xpForNextLevel'] as int,
      levelProgressRatio: (jsonSerialization['levelProgressRatio'] as num)
          .toDouble(),
      badges: _iba09wnt.Protocol()
          .deserialize<List<_ian6ah3x.BadgeProgressDto>>(
            jsonSerialization['badges'],
          ),
      approvedGallery: _iba09wnt.Protocol()
          .deserialize<List<_iduay1ff.SubmissionDetailDto>>(
            jsonSerialization['approvedGallery'],
          ),
      recentTransactions: _iba09wnt.Protocol()
          .deserialize<List<_is11l6zj.XPTransaction>>(
            jsonSerialization['recentTransactions'],
          ),
      friendCount: jsonSerialization['friendCount'] as int,
      isSelf: jsonSerialization['isSelf'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isSelf']),
    );
  }

  _ip5sj9r7.UserProfile profile;

  int currentRank;

  int xpForNextLevel;

  double levelProgressRatio;

  List<_ian6ah3x.BadgeProgressDto> badges;

  List<_iduay1ff.SubmissionDetailDto> approvedGallery;

  List<_is11l6zj.XPTransaction> recentTransactions;

  int friendCount;

  bool isSelf;

  /// Returns a shallow copy of this [ProfileOverviewDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ProfileOverviewDto copyWith({
    _ip5sj9r7.UserProfile? profile,
    int? currentRank,
    int? xpForNextLevel,
    double? levelProgressRatio,
    List<_ian6ah3x.BadgeProgressDto>? badges,
    List<_iduay1ff.SubmissionDetailDto>? approvedGallery,
    List<_is11l6zj.XPTransaction>? recentTransactions,
    int? friendCount,
    bool? isSelf,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ProfileOverviewDto',
      'profile': profile.toJson(),
      'currentRank': currentRank,
      'xpForNextLevel': xpForNextLevel,
      'levelProgressRatio': levelProgressRatio,
      'badges': badges.toJson(valueToJson: (v) => v.toJson()),
      'approvedGallery': approvedGallery.toJson(valueToJson: (v) => v.toJson()),
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'friendCount': friendCount,
      'isSelf': isSelf,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ProfileOverviewDto',
      'profile': profile.toJsonForProtocol(),
      'currentRank': currentRank,
      'xpForNextLevel': xpForNextLevel,
      'levelProgressRatio': levelProgressRatio,
      'badges': badges.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'approvedGallery': approvedGallery.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'friendCount': friendCount,
      'isSelf': isSelf,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ProfileOverviewDtoImpl extends ProfileOverviewDto {
  _ProfileOverviewDtoImpl({
    required _ip5sj9r7.UserProfile profile,
    required int currentRank,
    required int xpForNextLevel,
    required double levelProgressRatio,
    required List<_ian6ah3x.BadgeProgressDto> badges,
    required List<_iduay1ff.SubmissionDetailDto> approvedGallery,
    required List<_is11l6zj.XPTransaction> recentTransactions,
    required int friendCount,
    bool? isSelf,
  }) : super._(
         profile: profile,
         currentRank: currentRank,
         xpForNextLevel: xpForNextLevel,
         levelProgressRatio: levelProgressRatio,
         badges: badges,
         approvedGallery: approvedGallery,
         recentTransactions: recentTransactions,
         friendCount: friendCount,
         isSelf: isSelf,
       );

  /// Returns a shallow copy of this [ProfileOverviewDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ProfileOverviewDto copyWith({
    _ip5sj9r7.UserProfile? profile,
    int? currentRank,
    int? xpForNextLevel,
    double? levelProgressRatio,
    List<_ian6ah3x.BadgeProgressDto>? badges,
    List<_iduay1ff.SubmissionDetailDto>? approvedGallery,
    List<_is11l6zj.XPTransaction>? recentTransactions,
    int? friendCount,
    bool? isSelf,
  }) {
    return ProfileOverviewDto(
      profile: profile ?? this.profile.copyWith(),
      currentRank: currentRank ?? this.currentRank,
      xpForNextLevel: xpForNextLevel ?? this.xpForNextLevel,
      levelProgressRatio: levelProgressRatio ?? this.levelProgressRatio,
      badges: badges ?? this.badges.map((e0) => e0.copyWith()).toList(),
      approvedGallery:
          approvedGallery ??
          this.approvedGallery.map((e0) => e0.copyWith()).toList(),
      recentTransactions:
          recentTransactions ??
          this.recentTransactions.map((e0) => e0.copyWith()).toList(),
      friendCount: friendCount ?? this.friendCount,
      isSelf: isSelf ?? this.isSelf,
    );
  }
}

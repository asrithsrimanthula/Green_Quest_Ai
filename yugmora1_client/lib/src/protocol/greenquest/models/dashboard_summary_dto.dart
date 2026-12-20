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
import '../../greenquest/models/challenge_with_status_dto.dart' as _iiblwsja;
import '../../greenquest/models/leaderboard_row_dto.dart' as _ivq9vwmb;
import '../../greenquest/models/submission_detail_dto.dart' as _iduay1ff;
import '../../greenquest/models/user_profile.dart' as _ip5sj9r7;
import '../../greenquest/models/xp_transaction.dart' as _is11l6zj;

abstract class DashboardSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DashboardSummaryDto._({
    required this.profile,
    required this.pendingCount,
    required this.xpForNextLevel,
    required this.levelProgressRatio,
    required this.currentRank,
    required this.earnedBadges,
    required this.recentSubmissions,
    required this.recentTransactions,
    required this.recommendedChallenges,
    required this.weeklyChallenges,
    required this.monthlyChallenges,
    required this.leaderboardPreview,
  });

  factory DashboardSummaryDto({
    required _ip5sj9r7.UserProfile profile,
    required int pendingCount,
    required int xpForNextLevel,
    required double levelProgressRatio,
    required int currentRank,
    required List<_ian6ah3x.BadgeProgressDto> earnedBadges,
    required List<_iduay1ff.SubmissionDetailDto> recentSubmissions,
    required List<_is11l6zj.XPTransaction> recentTransactions,
    required List<_iiblwsja.ChallengeWithStatusDto> recommendedChallenges,
    required List<_iiblwsja.ChallengeWithStatusDto> weeklyChallenges,
    required List<_iiblwsja.ChallengeWithStatusDto> monthlyChallenges,
    required List<_ivq9vwmb.LeaderboardRowDto> leaderboardPreview,
  }) = _DashboardSummaryDtoImpl;

  factory DashboardSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return DashboardSummaryDto(
      profile: _iba09wnt.Protocol().deserialize<_ip5sj9r7.UserProfile>(
        jsonSerialization['profile'],
      ),
      pendingCount: jsonSerialization['pendingCount'] as int,
      xpForNextLevel: jsonSerialization['xpForNextLevel'] as int,
      levelProgressRatio: (jsonSerialization['levelProgressRatio'] as num)
          .toDouble(),
      currentRank: jsonSerialization['currentRank'] as int,
      earnedBadges: _iba09wnt.Protocol()
          .deserialize<List<_ian6ah3x.BadgeProgressDto>>(
            jsonSerialization['earnedBadges'],
          ),
      recentSubmissions: _iba09wnt.Protocol()
          .deserialize<List<_iduay1ff.SubmissionDetailDto>>(
            jsonSerialization['recentSubmissions'],
          ),
      recentTransactions: _iba09wnt.Protocol()
          .deserialize<List<_is11l6zj.XPTransaction>>(
            jsonSerialization['recentTransactions'],
          ),
      recommendedChallenges: _iba09wnt.Protocol()
          .deserialize<List<_iiblwsja.ChallengeWithStatusDto>>(
            jsonSerialization['recommendedChallenges'],
          ),
      weeklyChallenges: _iba09wnt.Protocol()
          .deserialize<List<_iiblwsja.ChallengeWithStatusDto>>(
            jsonSerialization['weeklyChallenges'],
          ),
      monthlyChallenges: _iba09wnt.Protocol()
          .deserialize<List<_iiblwsja.ChallengeWithStatusDto>>(
            jsonSerialization['monthlyChallenges'],
          ),
      leaderboardPreview: _iba09wnt.Protocol()
          .deserialize<List<_ivq9vwmb.LeaderboardRowDto>>(
            jsonSerialization['leaderboardPreview'],
          ),
    );
  }

  _ip5sj9r7.UserProfile profile;

  int pendingCount;

  int xpForNextLevel;

  double levelProgressRatio;

  int currentRank;

  List<_ian6ah3x.BadgeProgressDto> earnedBadges;

  List<_iduay1ff.SubmissionDetailDto> recentSubmissions;

  List<_is11l6zj.XPTransaction> recentTransactions;

  List<_iiblwsja.ChallengeWithStatusDto> recommendedChallenges;

  List<_iiblwsja.ChallengeWithStatusDto> weeklyChallenges;

  List<_iiblwsja.ChallengeWithStatusDto> monthlyChallenges;

  List<_ivq9vwmb.LeaderboardRowDto> leaderboardPreview;

  /// Returns a shallow copy of this [DashboardSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DashboardSummaryDto copyWith({
    _ip5sj9r7.UserProfile? profile,
    int? pendingCount,
    int? xpForNextLevel,
    double? levelProgressRatio,
    int? currentRank,
    List<_ian6ah3x.BadgeProgressDto>? earnedBadges,
    List<_iduay1ff.SubmissionDetailDto>? recentSubmissions,
    List<_is11l6zj.XPTransaction>? recentTransactions,
    List<_iiblwsja.ChallengeWithStatusDto>? recommendedChallenges,
    List<_iiblwsja.ChallengeWithStatusDto>? weeklyChallenges,
    List<_iiblwsja.ChallengeWithStatusDto>? monthlyChallenges,
    List<_ivq9vwmb.LeaderboardRowDto>? leaderboardPreview,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DashboardSummaryDto',
      'profile': profile.toJson(),
      'pendingCount': pendingCount,
      'xpForNextLevel': xpForNextLevel,
      'levelProgressRatio': levelProgressRatio,
      'currentRank': currentRank,
      'earnedBadges': earnedBadges.toJson(valueToJson: (v) => v.toJson()),
      'recentSubmissions': recentSubmissions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recommendedChallenges': recommendedChallenges.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'weeklyChallenges': weeklyChallenges.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'monthlyChallenges': monthlyChallenges.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'leaderboardPreview': leaderboardPreview.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DashboardSummaryDto',
      'profile': profile.toJsonForProtocol(),
      'pendingCount': pendingCount,
      'xpForNextLevel': xpForNextLevel,
      'levelProgressRatio': levelProgressRatio,
      'currentRank': currentRank,
      'earnedBadges': earnedBadges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentSubmissions': recentSubmissions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recommendedChallenges': recommendedChallenges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weeklyChallenges': weeklyChallenges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'monthlyChallenges': monthlyChallenges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'leaderboardPreview': leaderboardPreview.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DashboardSummaryDtoImpl extends DashboardSummaryDto {
  _DashboardSummaryDtoImpl({
    required _ip5sj9r7.UserProfile profile,
    required int pendingCount,
    required int xpForNextLevel,
    required double levelProgressRatio,
    required int currentRank,
    required List<_ian6ah3x.BadgeProgressDto> earnedBadges,
    required List<_iduay1ff.SubmissionDetailDto> recentSubmissions,
    required List<_is11l6zj.XPTransaction> recentTransactions,
    required List<_iiblwsja.ChallengeWithStatusDto> recommendedChallenges,
    required List<_iiblwsja.ChallengeWithStatusDto> weeklyChallenges,
    required List<_iiblwsja.ChallengeWithStatusDto> monthlyChallenges,
    required List<_ivq9vwmb.LeaderboardRowDto> leaderboardPreview,
  }) : super._(
         profile: profile,
         pendingCount: pendingCount,
         xpForNextLevel: xpForNextLevel,
         levelProgressRatio: levelProgressRatio,
         currentRank: currentRank,
         earnedBadges: earnedBadges,
         recentSubmissions: recentSubmissions,
         recentTransactions: recentTransactions,
         recommendedChallenges: recommendedChallenges,
         weeklyChallenges: weeklyChallenges,
         monthlyChallenges: monthlyChallenges,
         leaderboardPreview: leaderboardPreview,
       );

  /// Returns a shallow copy of this [DashboardSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DashboardSummaryDto copyWith({
    _ip5sj9r7.UserProfile? profile,
    int? pendingCount,
    int? xpForNextLevel,
    double? levelProgressRatio,
    int? currentRank,
    List<_ian6ah3x.BadgeProgressDto>? earnedBadges,
    List<_iduay1ff.SubmissionDetailDto>? recentSubmissions,
    List<_is11l6zj.XPTransaction>? recentTransactions,
    List<_iiblwsja.ChallengeWithStatusDto>? recommendedChallenges,
    List<_iiblwsja.ChallengeWithStatusDto>? weeklyChallenges,
    List<_iiblwsja.ChallengeWithStatusDto>? monthlyChallenges,
    List<_ivq9vwmb.LeaderboardRowDto>? leaderboardPreview,
  }) {
    return DashboardSummaryDto(
      profile: profile ?? this.profile.copyWith(),
      pendingCount: pendingCount ?? this.pendingCount,
      xpForNextLevel: xpForNextLevel ?? this.xpForNextLevel,
      levelProgressRatio: levelProgressRatio ?? this.levelProgressRatio,
      currentRank: currentRank ?? this.currentRank,
      earnedBadges:
          earnedBadges ?? this.earnedBadges.map((e0) => e0.copyWith()).toList(),
      recentSubmissions:
          recentSubmissions ??
          this.recentSubmissions.map((e0) => e0.copyWith()).toList(),
      recentTransactions:
          recentTransactions ??
          this.recentTransactions.map((e0) => e0.copyWith()).toList(),
      recommendedChallenges:
          recommendedChallenges ??
          this.recommendedChallenges.map((e0) => e0.copyWith()).toList(),
      weeklyChallenges:
          weeklyChallenges ??
          this.weeklyChallenges.map((e0) => e0.copyWith()).toList(),
      monthlyChallenges:
          monthlyChallenges ??
          this.monthlyChallenges.map((e0) => e0.copyWith()).toList(),
      leaderboardPreview:
          leaderboardPreview ??
          this.leaderboardPreview.map((e0) => e0.copyWith()).toList(),
    );
  }
}

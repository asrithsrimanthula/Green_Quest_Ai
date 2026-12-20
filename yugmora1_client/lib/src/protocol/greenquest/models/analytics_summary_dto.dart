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
import '../../greenquest/models/category_stat_dto.dart' as _iapvoabd;
import '../../greenquest/models/challenge.dart' as _ium3s6a3;
import '../../greenquest/models/college_stat_dto.dart' as _imsd00wi;
import '../../greenquest/models/time_series_point_dto.dart' as _ibz3bgr0;

abstract class AnalyticsSummaryDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AnalyticsSummaryDto._({
    required this.totalApprovedActivities,
    required this.totalParticipatingUsers,
    required this.totalSubmissions,
    required this.totalChallenges,
    required this.overallCompletionRate,
    required this.categoryStats,
    required this.popularChallenges,
    required this.weeklyTrend,
    required this.monthlyTrend,
    required this.collegeStats,
    required this.communityStats,
    required this.methodologyNote,
  });

  factory AnalyticsSummaryDto({
    required int totalApprovedActivities,
    required int totalParticipatingUsers,
    required int totalSubmissions,
    required int totalChallenges,
    required double overallCompletionRate,
    required List<_iapvoabd.CategoryStatDto> categoryStats,
    required List<_ium3s6a3.Challenge> popularChallenges,
    required List<_ibz3bgr0.TimeSeriesPointDto> weeklyTrend,
    required List<_ibz3bgr0.TimeSeriesPointDto> monthlyTrend,
    required List<_imsd00wi.CollegeStatDto> collegeStats,
    required List<_imsd00wi.CollegeStatDto> communityStats,
    required String methodologyNote,
  }) = _AnalyticsSummaryDtoImpl;

  factory AnalyticsSummaryDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AnalyticsSummaryDto(
      totalApprovedActivities:
          jsonSerialization['totalApprovedActivities'] as int,
      totalParticipatingUsers:
          jsonSerialization['totalParticipatingUsers'] as int,
      totalSubmissions: jsonSerialization['totalSubmissions'] as int,
      totalChallenges: jsonSerialization['totalChallenges'] as int,
      overallCompletionRate: (jsonSerialization['overallCompletionRate'] as num)
          .toDouble(),
      categoryStats: _iba09wnt.Protocol()
          .deserialize<List<_iapvoabd.CategoryStatDto>>(
            jsonSerialization['categoryStats'],
          ),
      popularChallenges: _iba09wnt.Protocol()
          .deserialize<List<_ium3s6a3.Challenge>>(
            jsonSerialization['popularChallenges'],
          ),
      weeklyTrend: _iba09wnt.Protocol()
          .deserialize<List<_ibz3bgr0.TimeSeriesPointDto>>(
            jsonSerialization['weeklyTrend'],
          ),
      monthlyTrend: _iba09wnt.Protocol()
          .deserialize<List<_ibz3bgr0.TimeSeriesPointDto>>(
            jsonSerialization['monthlyTrend'],
          ),
      collegeStats: _iba09wnt.Protocol()
          .deserialize<List<_imsd00wi.CollegeStatDto>>(
            jsonSerialization['collegeStats'],
          ),
      communityStats: _iba09wnt.Protocol()
          .deserialize<List<_imsd00wi.CollegeStatDto>>(
            jsonSerialization['communityStats'],
          ),
      methodologyNote: jsonSerialization['methodologyNote'] as String,
    );
  }

  int totalApprovedActivities;

  int totalParticipatingUsers;

  int totalSubmissions;

  int totalChallenges;

  double overallCompletionRate;

  List<_iapvoabd.CategoryStatDto> categoryStats;

  List<_ium3s6a3.Challenge> popularChallenges;

  List<_ibz3bgr0.TimeSeriesPointDto> weeklyTrend;

  List<_ibz3bgr0.TimeSeriesPointDto> monthlyTrend;

  List<_imsd00wi.CollegeStatDto> collegeStats;

  List<_imsd00wi.CollegeStatDto> communityStats;

  String methodologyNote;

  /// Returns a shallow copy of this [AnalyticsSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AnalyticsSummaryDto copyWith({
    int? totalApprovedActivities,
    int? totalParticipatingUsers,
    int? totalSubmissions,
    int? totalChallenges,
    double? overallCompletionRate,
    List<_iapvoabd.CategoryStatDto>? categoryStats,
    List<_ium3s6a3.Challenge>? popularChallenges,
    List<_ibz3bgr0.TimeSeriesPointDto>? weeklyTrend,
    List<_ibz3bgr0.TimeSeriesPointDto>? monthlyTrend,
    List<_imsd00wi.CollegeStatDto>? collegeStats,
    List<_imsd00wi.CollegeStatDto>? communityStats,
    String? methodologyNote,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AnalyticsSummaryDto',
      'totalApprovedActivities': totalApprovedActivities,
      'totalParticipatingUsers': totalParticipatingUsers,
      'totalSubmissions': totalSubmissions,
      'totalChallenges': totalChallenges,
      'overallCompletionRate': overallCompletionRate,
      'categoryStats': categoryStats.toJson(valueToJson: (v) => v.toJson()),
      'popularChallenges': popularChallenges.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'weeklyTrend': weeklyTrend.toJson(valueToJson: (v) => v.toJson()),
      'monthlyTrend': monthlyTrend.toJson(valueToJson: (v) => v.toJson()),
      'collegeStats': collegeStats.toJson(valueToJson: (v) => v.toJson()),
      'communityStats': communityStats.toJson(valueToJson: (v) => v.toJson()),
      'methodologyNote': methodologyNote,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AnalyticsSummaryDto',
      'totalApprovedActivities': totalApprovedActivities,
      'totalParticipatingUsers': totalParticipatingUsers,
      'totalSubmissions': totalSubmissions,
      'totalChallenges': totalChallenges,
      'overallCompletionRate': overallCompletionRate,
      'categoryStats': categoryStats.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'popularChallenges': popularChallenges.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'weeklyTrend': weeklyTrend.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'monthlyTrend': monthlyTrend.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'collegeStats': collegeStats.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'communityStats': communityStats.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'methodologyNote': methodologyNote,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AnalyticsSummaryDtoImpl extends AnalyticsSummaryDto {
  _AnalyticsSummaryDtoImpl({
    required int totalApprovedActivities,
    required int totalParticipatingUsers,
    required int totalSubmissions,
    required int totalChallenges,
    required double overallCompletionRate,
    required List<_iapvoabd.CategoryStatDto> categoryStats,
    required List<_ium3s6a3.Challenge> popularChallenges,
    required List<_ibz3bgr0.TimeSeriesPointDto> weeklyTrend,
    required List<_ibz3bgr0.TimeSeriesPointDto> monthlyTrend,
    required List<_imsd00wi.CollegeStatDto> collegeStats,
    required List<_imsd00wi.CollegeStatDto> communityStats,
    required String methodologyNote,
  }) : super._(
         totalApprovedActivities: totalApprovedActivities,
         totalParticipatingUsers: totalParticipatingUsers,
         totalSubmissions: totalSubmissions,
         totalChallenges: totalChallenges,
         overallCompletionRate: overallCompletionRate,
         categoryStats: categoryStats,
         popularChallenges: popularChallenges,
         weeklyTrend: weeklyTrend,
         monthlyTrend: monthlyTrend,
         collegeStats: collegeStats,
         communityStats: communityStats,
         methodologyNote: methodologyNote,
       );

  /// Returns a shallow copy of this [AnalyticsSummaryDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AnalyticsSummaryDto copyWith({
    int? totalApprovedActivities,
    int? totalParticipatingUsers,
    int? totalSubmissions,
    int? totalChallenges,
    double? overallCompletionRate,
    List<_iapvoabd.CategoryStatDto>? categoryStats,
    List<_ium3s6a3.Challenge>? popularChallenges,
    List<_ibz3bgr0.TimeSeriesPointDto>? weeklyTrend,
    List<_ibz3bgr0.TimeSeriesPointDto>? monthlyTrend,
    List<_imsd00wi.CollegeStatDto>? collegeStats,
    List<_imsd00wi.CollegeStatDto>? communityStats,
    String? methodologyNote,
  }) {
    return AnalyticsSummaryDto(
      totalApprovedActivities:
          totalApprovedActivities ?? this.totalApprovedActivities,
      totalParticipatingUsers:
          totalParticipatingUsers ?? this.totalParticipatingUsers,
      totalSubmissions: totalSubmissions ?? this.totalSubmissions,
      totalChallenges: totalChallenges ?? this.totalChallenges,
      overallCompletionRate:
          overallCompletionRate ?? this.overallCompletionRate,
      categoryStats:
          categoryStats ??
          this.categoryStats.map((e0) => e0.copyWith()).toList(),
      popularChallenges:
          popularChallenges ??
          this.popularChallenges.map((e0) => e0.copyWith()).toList(),
      weeklyTrend:
          weeklyTrend ?? this.weeklyTrend.map((e0) => e0.copyWith()).toList(),
      monthlyTrend:
          monthlyTrend ?? this.monthlyTrend.map((e0) => e0.copyWith()).toList(),
      collegeStats:
          collegeStats ?? this.collegeStats.map((e0) => e0.copyWith()).toList(),
      communityStats:
          communityStats ??
          this.communityStats.map((e0) => e0.copyWith()).toList(),
      methodologyNote: methodologyNote ?? this.methodologyNote,
    );
  }
}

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
import '../../greenquest/models/admin_review.dart' as _ie1e026d;

abstract class AdminOverviewDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminOverviewDto._({
    required this.totalUsers,
    required this.totalChallenges,
    required this.pendingReviewCount,
    required this.flaggedCount,
    required this.approvedCount,
    required this.rejectedCount,
    required this.recentReviews,
  });

  factory AdminOverviewDto({
    required int totalUsers,
    required int totalChallenges,
    required int pendingReviewCount,
    required int flaggedCount,
    required int approvedCount,
    required int rejectedCount,
    required List<_ie1e026d.AdminReview> recentReviews,
  }) = _AdminOverviewDtoImpl;

  factory AdminOverviewDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminOverviewDto(
      totalUsers: jsonSerialization['totalUsers'] as int,
      totalChallenges: jsonSerialization['totalChallenges'] as int,
      pendingReviewCount: jsonSerialization['pendingReviewCount'] as int,
      flaggedCount: jsonSerialization['flaggedCount'] as int,
      approvedCount: jsonSerialization['approvedCount'] as int,
      rejectedCount: jsonSerialization['rejectedCount'] as int,
      recentReviews: _iba09wnt.Protocol()
          .deserialize<List<_ie1e026d.AdminReview>>(
            jsonSerialization['recentReviews'],
          ),
    );
  }

  int totalUsers;

  int totalChallenges;

  int pendingReviewCount;

  int flaggedCount;

  int approvedCount;

  int rejectedCount;

  List<_ie1e026d.AdminReview> recentReviews;

  /// Returns a shallow copy of this [AdminOverviewDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminOverviewDto copyWith({
    int? totalUsers,
    int? totalChallenges,
    int? pendingReviewCount,
    int? flaggedCount,
    int? approvedCount,
    int? rejectedCount,
    List<_ie1e026d.AdminReview>? recentReviews,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminOverviewDto',
      'totalUsers': totalUsers,
      'totalChallenges': totalChallenges,
      'pendingReviewCount': pendingReviewCount,
      'flaggedCount': flaggedCount,
      'approvedCount': approvedCount,
      'rejectedCount': rejectedCount,
      'recentReviews': recentReviews.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminOverviewDto',
      'totalUsers': totalUsers,
      'totalChallenges': totalChallenges,
      'pendingReviewCount': pendingReviewCount,
      'flaggedCount': flaggedCount,
      'approvedCount': approvedCount,
      'rejectedCount': rejectedCount,
      'recentReviews': recentReviews.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminOverviewDtoImpl extends AdminOverviewDto {
  _AdminOverviewDtoImpl({
    required int totalUsers,
    required int totalChallenges,
    required int pendingReviewCount,
    required int flaggedCount,
    required int approvedCount,
    required int rejectedCount,
    required List<_ie1e026d.AdminReview> recentReviews,
  }) : super._(
         totalUsers: totalUsers,
         totalChallenges: totalChallenges,
         pendingReviewCount: pendingReviewCount,
         flaggedCount: flaggedCount,
         approvedCount: approvedCount,
         rejectedCount: rejectedCount,
         recentReviews: recentReviews,
       );

  /// Returns a shallow copy of this [AdminOverviewDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminOverviewDto copyWith({
    int? totalUsers,
    int? totalChallenges,
    int? pendingReviewCount,
    int? flaggedCount,
    int? approvedCount,
    int? rejectedCount,
    List<_ie1e026d.AdminReview>? recentReviews,
  }) {
    return AdminOverviewDto(
      totalUsers: totalUsers ?? this.totalUsers,
      totalChallenges: totalChallenges ?? this.totalChallenges,
      pendingReviewCount: pendingReviewCount ?? this.pendingReviewCount,
      flaggedCount: flaggedCount ?? this.flaggedCount,
      approvedCount: approvedCount ?? this.approvedCount,
      rejectedCount: rejectedCount ?? this.rejectedCount,
      recentReviews:
          recentReviews ??
          this.recentReviews.map((e0) => e0.copyWith()).toList(),
    );
  }
}

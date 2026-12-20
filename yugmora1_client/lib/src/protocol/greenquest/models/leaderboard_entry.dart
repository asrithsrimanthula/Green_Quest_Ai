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
import '../../greenquest/models/leaderboard_period.dart' as _iwyu26xf;

abstract class LeaderboardEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LeaderboardEntry._({
    this.id,
    required this.userProfileId,
    required this.period,
    required this.periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) : xp = xp ?? 0,
       completedCount = completedCount ?? 0,
       updatedAt = updatedAt ?? DateTime.now();

  factory LeaderboardEntry({
    int? id,
    required int userProfileId,
    required _iwyu26xf.LeaderboardPeriod period,
    required String periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) = _LeaderboardEntryImpl;

  factory LeaderboardEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LeaderboardEntry(
      id: jsonSerialization['id'] as int?,
      userProfileId: jsonSerialization['userProfileId'] as int,
      period: _iwyu26xf.LeaderboardPeriod.fromJson(
        (jsonSerialization['period'] as String),
      ),
      periodKey: jsonSerialization['periodKey'] as String,
      xp: jsonSerialization['xp'] as int?,
      completedCount: jsonSerialization['completedCount'] as int?,
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userProfileId;

  _iwyu26xf.LeaderboardPeriod period;

  String periodKey;

  int xp;

  int completedCount;

  DateTime updatedAt;

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LeaderboardEntry copyWith({
    int? id,
    int? userProfileId,
    _iwyu26xf.LeaderboardPeriod? period,
    String? periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LeaderboardEntry',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'period': period.toJson(),
      'periodKey': periodKey,
      'xp': xp,
      'completedCount': completedCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LeaderboardEntry',
      if (id != null) 'id': id,
      'userProfileId': userProfileId,
      'period': period.toJson(),
      'periodKey': periodKey,
      'xp': xp,
      'completedCount': completedCount,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LeaderboardEntryImpl extends LeaderboardEntry {
  _LeaderboardEntryImpl({
    int? id,
    required int userProfileId,
    required _iwyu26xf.LeaderboardPeriod period,
    required String periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         userProfileId: userProfileId,
         period: period,
         periodKey: periodKey,
         xp: xp,
         completedCount: completedCount,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [LeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LeaderboardEntry copyWith({
    Object? id = _Undefined,
    int? userProfileId,
    _iwyu26xf.LeaderboardPeriod? period,
    String? periodKey,
    int? xp,
    int? completedCount,
    DateTime? updatedAt,
  }) {
    return LeaderboardEntry(
      id: id is int? ? id : this.id,
      userProfileId: userProfileId ?? this.userProfileId,
      period: period ?? this.period,
      periodKey: periodKey ?? this.periodKey,
      xp: xp ?? this.xp,
      completedCount: completedCount ?? this.completedCount,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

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
import '../../greenquest/models/badge.dart' as _ih6ecar6;

abstract class BadgeProgressDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BadgeProgressDto._({
    required this.badge,
    required this.earned,
    this.earnedAt,
    required this.currentValue,
    required this.targetValue,
  });

  factory BadgeProgressDto({
    required _ih6ecar6.Badge badge,
    required bool earned,
    DateTime? earnedAt,
    required int currentValue,
    required int targetValue,
  }) = _BadgeProgressDtoImpl;

  factory BadgeProgressDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return BadgeProgressDto(
      badge: _iba09wnt.Protocol().deserialize<_ih6ecar6.Badge>(
        jsonSerialization['badge'],
      ),
      earned: _isc.BoolJsonExtension.fromJson(jsonSerialization['earned']),
      earnedAt: jsonSerialization['earnedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['earnedAt']),
      currentValue: jsonSerialization['currentValue'] as int,
      targetValue: jsonSerialization['targetValue'] as int,
    );
  }

  _ih6ecar6.Badge badge;

  bool earned;

  DateTime? earnedAt;

  int currentValue;

  int targetValue;

  /// Returns a shallow copy of this [BadgeProgressDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BadgeProgressDto copyWith({
    _ih6ecar6.Badge? badge,
    bool? earned,
    DateTime? earnedAt = const _isc.$UndefinedDateTime(),
    int? currentValue,
    int? targetValue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BadgeProgressDto',
      'badge': badge.toJson(),
      'earned': earned,
      if (earnedAt != null) 'earnedAt': earnedAt?.toJson(),
      'currentValue': currentValue,
      'targetValue': targetValue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BadgeProgressDto',
      'badge': badge.toJsonForProtocol(),
      'earned': earned,
      if (earnedAt != null) 'earnedAt': earnedAt?.toJson(),
      'currentValue': currentValue,
      'targetValue': targetValue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _BadgeProgressDtoImpl extends BadgeProgressDto {
  _BadgeProgressDtoImpl({
    required _ih6ecar6.Badge badge,
    required bool earned,
    DateTime? earnedAt,
    required int currentValue,
    required int targetValue,
  }) : super._(
         badge: badge,
         earned: earned,
         earnedAt: earnedAt,
         currentValue: currentValue,
         targetValue: targetValue,
       );

  /// Returns a shallow copy of this [BadgeProgressDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BadgeProgressDto copyWith({
    _ih6ecar6.Badge? badge,
    bool? earned,
    DateTime? earnedAt = const _isc.$UndefinedDateTime(),
    int? currentValue,
    int? targetValue,
  }) {
    return BadgeProgressDto(
      badge: badge ?? this.badge.copyWith(),
      earned: earned ?? this.earned,
      earnedAt: earnedAt is _isc.UndefinedSentinel ? this.earnedAt : earnedAt,
      currentValue: currentValue ?? this.currentValue,
      targetValue: targetValue ?? this.targetValue,
    );
  }
}

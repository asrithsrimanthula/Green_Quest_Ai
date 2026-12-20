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

abstract class CollegeStatDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CollegeStatDto._({
    required this.name,
    required this.participants,
    required this.approvedCount,
    required this.totalXp,
  });

  factory CollegeStatDto({
    required String name,
    required int participants,
    required int approvedCount,
    required int totalXp,
  }) = _CollegeStatDtoImpl;

  factory CollegeStatDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CollegeStatDto(
      name: jsonSerialization['name'] as String,
      participants: jsonSerialization['participants'] as int,
      approvedCount: jsonSerialization['approvedCount'] as int,
      totalXp: jsonSerialization['totalXp'] as int,
    );
  }

  String name;

  int participants;

  int approvedCount;

  int totalXp;

  /// Returns a shallow copy of this [CollegeStatDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CollegeStatDto copyWith({
    String? name,
    int? participants,
    int? approvedCount,
    int? totalXp,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CollegeStatDto',
      'name': name,
      'participants': participants,
      'approvedCount': approvedCount,
      'totalXp': totalXp,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CollegeStatDto',
      'name': name,
      'participants': participants,
      'approvedCount': approvedCount,
      'totalXp': totalXp,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CollegeStatDtoImpl extends CollegeStatDto {
  _CollegeStatDtoImpl({
    required String name,
    required int participants,
    required int approvedCount,
    required int totalXp,
  }) : super._(
         name: name,
         participants: participants,
         approvedCount: approvedCount,
         totalXp: totalXp,
       );

  /// Returns a shallow copy of this [CollegeStatDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CollegeStatDto copyWith({
    String? name,
    int? participants,
    int? approvedCount,
    int? totalXp,
  }) {
    return CollegeStatDto(
      name: name ?? this.name,
      participants: participants ?? this.participants,
      approvedCount: approvedCount ?? this.approvedCount,
      totalXp: totalXp ?? this.totalXp,
    );
  }
}

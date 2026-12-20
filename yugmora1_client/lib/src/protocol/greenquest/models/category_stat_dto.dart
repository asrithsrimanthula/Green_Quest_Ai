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

abstract class CategoryStatDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CategoryStatDto._({
    required this.categoryName,
    required this.colorHex,
    required this.approvedCount,
    required this.challengeCount,
  });

  factory CategoryStatDto({
    required String categoryName,
    required String colorHex,
    required int approvedCount,
    required int challengeCount,
  }) = _CategoryStatDtoImpl;

  factory CategoryStatDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return CategoryStatDto(
      categoryName: jsonSerialization['categoryName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      approvedCount: jsonSerialization['approvedCount'] as int,
      challengeCount: jsonSerialization['challengeCount'] as int,
    );
  }

  String categoryName;

  String colorHex;

  int approvedCount;

  int challengeCount;

  /// Returns a shallow copy of this [CategoryStatDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CategoryStatDto copyWith({
    String? categoryName,
    String? colorHex,
    int? approvedCount,
    int? challengeCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CategoryStatDto',
      'categoryName': categoryName,
      'colorHex': colorHex,
      'approvedCount': approvedCount,
      'challengeCount': challengeCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CategoryStatDto',
      'categoryName': categoryName,
      'colorHex': colorHex,
      'approvedCount': approvedCount,
      'challengeCount': challengeCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CategoryStatDtoImpl extends CategoryStatDto {
  _CategoryStatDtoImpl({
    required String categoryName,
    required String colorHex,
    required int approvedCount,
    required int challengeCount,
  }) : super._(
         categoryName: categoryName,
         colorHex: colorHex,
         approvedCount: approvedCount,
         challengeCount: challengeCount,
       );

  /// Returns a shallow copy of this [CategoryStatDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CategoryStatDto copyWith({
    String? categoryName,
    String? colorHex,
    int? approvedCount,
    int? challengeCount,
  }) {
    return CategoryStatDto(
      categoryName: categoryName ?? this.categoryName,
      colorHex: colorHex ?? this.colorHex,
      approvedCount: approvedCount ?? this.approvedCount,
      challengeCount: challengeCount ?? this.challengeCount,
    );
  }
}

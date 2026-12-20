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

abstract class ChallengeCategory
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ChallengeCategory._({
    this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.iconName,
    required this.colorHex,
    int? sortOrder,
  }) : sortOrder = sortOrder ?? 0;

  factory ChallengeCategory({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String iconName,
    required String colorHex,
    int? sortOrder,
  }) = _ChallengeCategoryImpl;

  factory ChallengeCategory.fromJson(Map<String, dynamic> jsonSerialization) {
    return ChallengeCategory(
      id: jsonSerialization['id'] as int?,
      slug: jsonSerialization['slug'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      iconName: jsonSerialization['iconName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      sortOrder: jsonSerialization['sortOrder'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String slug;

  String name;

  String description;

  String iconName;

  String colorHex;

  int sortOrder;

  /// Returns a shallow copy of this [ChallengeCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ChallengeCategory copyWith({
    int? id,
    String? slug,
    String? name,
    String? description,
    String? iconName,
    String? colorHex,
    int? sortOrder,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ChallengeCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'sortOrder': sortOrder,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ChallengeCategory',
      if (id != null) 'id': id,
      'slug': slug,
      'name': name,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'sortOrder': sortOrder,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ChallengeCategoryImpl extends ChallengeCategory {
  _ChallengeCategoryImpl({
    int? id,
    required String slug,
    required String name,
    required String description,
    required String iconName,
    required String colorHex,
    int? sortOrder,
  }) : super._(
         id: id,
         slug: slug,
         name: name,
         description: description,
         iconName: iconName,
         colorHex: colorHex,
         sortOrder: sortOrder,
       );

  /// Returns a shallow copy of this [ChallengeCategory]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ChallengeCategory copyWith({
    Object? id = _Undefined,
    String? slug,
    String? name,
    String? description,
    String? iconName,
    String? colorHex,
    int? sortOrder,
  }) {
    return ChallengeCategory(
      id: id is int? ? id : this.id,
      slug: slug ?? this.slug,
      name: name ?? this.name,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }
}

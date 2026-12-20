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

abstract class Badge
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Badge._({
    this.id,
    required this.code,
    required this.title,
    required this.description,
    required this.iconName,
    required this.colorHex,
    required this.milestoneType,
    required this.threshold,
    int? xpBonus,
    bool? isActive,
  }) : xpBonus = xpBonus ?? 0,
       isActive = isActive ?? true;

  factory Badge({
    int? id,
    required String code,
    required String title,
    required String description,
    required String iconName,
    required String colorHex,
    required String milestoneType,
    required int threshold,
    int? xpBonus,
    bool? isActive,
  }) = _BadgeImpl;

  factory Badge.fromJson(Map<String, dynamic> jsonSerialization) {
    return Badge(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      iconName: jsonSerialization['iconName'] as String,
      colorHex: jsonSerialization['colorHex'] as String,
      milestoneType: jsonSerialization['milestoneType'] as String,
      threshold: jsonSerialization['threshold'] as int,
      xpBonus: jsonSerialization['xpBonus'] as int?,
      isActive: jsonSerialization['isActive'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isActive']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String title;

  String description;

  String iconName;

  String colorHex;

  String milestoneType;

  int threshold;

  int xpBonus;

  bool isActive;

  /// Returns a shallow copy of this [Badge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Badge copyWith({
    int? id,
    String? code,
    String? title,
    String? description,
    String? iconName,
    String? colorHex,
    String? milestoneType,
    int? threshold,
    int? xpBonus,
    bool? isActive,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Badge',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'milestoneType': milestoneType,
      'threshold': threshold,
      'xpBonus': xpBonus,
      'isActive': isActive,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Badge',
      if (id != null) 'id': id,
      'code': code,
      'title': title,
      'description': description,
      'iconName': iconName,
      'colorHex': colorHex,
      'milestoneType': milestoneType,
      'threshold': threshold,
      'xpBonus': xpBonus,
      'isActive': isActive,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BadgeImpl extends Badge {
  _BadgeImpl({
    int? id,
    required String code,
    required String title,
    required String description,
    required String iconName,
    required String colorHex,
    required String milestoneType,
    required int threshold,
    int? xpBonus,
    bool? isActive,
  }) : super._(
         id: id,
         code: code,
         title: title,
         description: description,
         iconName: iconName,
         colorHex: colorHex,
         milestoneType: milestoneType,
         threshold: threshold,
         xpBonus: xpBonus,
         isActive: isActive,
       );

  /// Returns a shallow copy of this [Badge]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Badge copyWith({
    Object? id = _Undefined,
    String? code,
    String? title,
    String? description,
    String? iconName,
    String? colorHex,
    String? milestoneType,
    int? threshold,
    int? xpBonus,
    bool? isActive,
  }) {
    return Badge(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      title: title ?? this.title,
      description: description ?? this.description,
      iconName: iconName ?? this.iconName,
      colorHex: colorHex ?? this.colorHex,
      milestoneType: milestoneType ?? this.milestoneType,
      threshold: threshold ?? this.threshold,
      xpBonus: xpBonus ?? this.xpBonus,
      isActive: isActive ?? this.isActive,
    );
  }
}

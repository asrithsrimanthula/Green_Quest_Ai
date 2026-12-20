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

abstract class ImageFingerprint
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ImageFingerprint._({
    this.id,
    required this.submissionId,
    required this.authUserId,
    required this.challengeId,
    required this.sha256Hash,
    required this.perceptualHash,
    this.colorHistogram,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory ImageFingerprint({
    int? id,
    required int submissionId,
    required _isc.UuidValue authUserId,
    required int challengeId,
    required String sha256Hash,
    required String perceptualHash,
    String? colorHistogram,
    DateTime? createdAt,
  }) = _ImageFingerprintImpl;

  factory ImageFingerprint.fromJson(Map<String, dynamic> jsonSerialization) {
    return ImageFingerprint(
      id: jsonSerialization['id'] as int?,
      submissionId: jsonSerialization['submissionId'] as int,
      authUserId: _isc.UuidValueJsonExtension.fromJson(
        jsonSerialization['authUserId'],
      ),
      challengeId: jsonSerialization['challengeId'] as int,
      sha256Hash: jsonSerialization['sha256Hash'] as String,
      perceptualHash: jsonSerialization['perceptualHash'] as String,
      colorHistogram: jsonSerialization['colorHistogram'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int submissionId;

  _isc.UuidValue authUserId;

  int challengeId;

  String sha256Hash;

  String perceptualHash;

  String? colorHistogram;

  DateTime createdAt;

  /// Returns a shallow copy of this [ImageFingerprint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ImageFingerprint copyWith({
    int? id,
    int? submissionId,
    _isc.UuidValue? authUserId,
    int? challengeId,
    String? sha256Hash,
    String? perceptualHash,
    String? colorHistogram,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ImageFingerprint',
      if (id != null) 'id': id,
      'submissionId': submissionId,
      'authUserId': authUserId.toJson(),
      'challengeId': challengeId,
      'sha256Hash': sha256Hash,
      'perceptualHash': perceptualHash,
      if (colorHistogram != null) 'colorHistogram': colorHistogram,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ImageFingerprint',
      if (id != null) 'id': id,
      'submissionId': submissionId,
      'authUserId': authUserId.toJson(),
      'challengeId': challengeId,
      'sha256Hash': sha256Hash,
      'perceptualHash': perceptualHash,
      if (colorHistogram != null) 'colorHistogram': colorHistogram,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ImageFingerprintImpl extends ImageFingerprint {
  _ImageFingerprintImpl({
    int? id,
    required int submissionId,
    required _isc.UuidValue authUserId,
    required int challengeId,
    required String sha256Hash,
    required String perceptualHash,
    String? colorHistogram,
    DateTime? createdAt,
  }) : super._(
         id: id,
         submissionId: submissionId,
         authUserId: authUserId,
         challengeId: challengeId,
         sha256Hash: sha256Hash,
         perceptualHash: perceptualHash,
         colorHistogram: colorHistogram,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ImageFingerprint]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ImageFingerprint copyWith({
    Object? id = _Undefined,
    int? submissionId,
    _isc.UuidValue? authUserId,
    int? challengeId,
    String? sha256Hash,
    String? perceptualHash,
    Object? colorHistogram = _Undefined,
    DateTime? createdAt,
  }) {
    return ImageFingerprint(
      id: id is int? ? id : this.id,
      submissionId: submissionId ?? this.submissionId,
      authUserId: authUserId ?? this.authUserId,
      challengeId: challengeId ?? this.challengeId,
      sha256Hash: sha256Hash ?? this.sha256Hash,
      perceptualHash: perceptualHash ?? this.perceptualHash,
      colorHistogram: colorHistogram is String?
          ? colorHistogram
          : this.colorHistogram,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

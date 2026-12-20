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

abstract class UploadInitDto
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UploadInitDto._({
    required this.uploadDescription,
    required this.storagePath,
    required this.contentType,
  });

  factory UploadInitDto({
    required String uploadDescription,
    required String storagePath,
    required String contentType,
  }) = _UploadInitDtoImpl;

  factory UploadInitDto.fromJson(Map<String, dynamic> jsonSerialization) {
    return UploadInitDto(
      uploadDescription: jsonSerialization['uploadDescription'] as String,
      storagePath: jsonSerialization['storagePath'] as String,
      contentType: jsonSerialization['contentType'] as String,
    );
  }

  String uploadDescription;

  String storagePath;

  String contentType;

  /// Returns a shallow copy of this [UploadInitDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UploadInitDto copyWith({
    String? uploadDescription,
    String? storagePath,
    String? contentType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UploadInitDto',
      'uploadDescription': uploadDescription,
      'storagePath': storagePath,
      'contentType': contentType,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UploadInitDto',
      'uploadDescription': uploadDescription,
      'storagePath': storagePath,
      'contentType': contentType,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UploadInitDtoImpl extends UploadInitDto {
  _UploadInitDtoImpl({
    required String uploadDescription,
    required String storagePath,
    required String contentType,
  }) : super._(
         uploadDescription: uploadDescription,
         storagePath: storagePath,
         contentType: contentType,
       );

  /// Returns a shallow copy of this [UploadInitDto]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UploadInitDto copyWith({
    String? uploadDescription,
    String? storagePath,
    String? contentType,
  }) {
    return UploadInitDto(
      uploadDescription: uploadDescription ?? this.uploadDescription,
      storagePath: storagePath ?? this.storagePath,
      contentType: contentType ?? this.contentType,
    );
  }
}

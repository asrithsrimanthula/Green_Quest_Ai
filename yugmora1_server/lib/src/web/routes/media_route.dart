import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart' hide UserProfile;

import '../../generated/protocol.dart';

/// Serves uploaded challenge evidence photographs safely from Serverpod
/// Cloud Storage (`private`).
///
/// Only approved submissions whose author opted into public display AND
/// explicitly checked public display consent on the submission are served
/// without owner/admin authentication.
class MediaRoute extends Route {
  @override
  Future<Result> handleCall(Session session, Request request) async {
    final path = request.url.queryParameters['path']?.trim() ?? '';
    if (path.isEmpty ||
        path.contains('..') ||
        (!path.startsWith('evidence/') && !path.startsWith('avatars/'))) {
      return Response.badRequest(body: Body.fromString('Invalid media path.'));
    }

    if (path.startsWith('avatars/')) {
      final expectedUrl = '/gq-media?path=${Uri.encodeQueryComponent(path)}';
      final owner = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.avatarUrl.equals(expectedUrl),
      );
      if (owner == null || owner.isSuspended) {
        return Response.notFound(body: Body.fromString('Avatar not found.'));
      }

      final isPublic =
          owner.publicProfileOptIn || owner.publicAchievementsOptIn;
      if (!isPublic) {
        final authUserId = session.authenticated?.authUserId;
        if (authUserId == null) {
          return Response.forbidden(body: Body.fromString('Not authorized.'));
        }
        if (owner.authUserId != authUserId) {
          final caller = await UserProfile.db.findFirstRow(
            session,
            where: (t) => t.authUserId.equals(authUserId),
          );
          if (!(caller?.isAdmin ?? false)) {
            return Response.forbidden(body: Body.fromString('Not authorized.'));
          }
        }
      }

      final ByteData fileData = await session.storage.retrieveFile(
        storageId: 'private',
        path: path,
      );
      final bytes = fileData.buffer.asUint8List(
        fileData.offsetInBytes,
        fileData.lengthInBytes,
      );
      final ext = path.split('.').last.toLowerCase();
      final mime = switch (ext) {
        'png' => MimeType('image', 'png'),
        'webp' => MimeType('image', 'webp'),
        _ => MimeType('image', 'jpeg'),
      };
      return Response.ok(body: Body.fromData(bytes, mimeType: mime));
    }

    final submission = await Submission.db.findFirstRow(
      session,
      where: (t) => t.imageStoragePath.equals(path),
    );
    if (submission == null) {
      return Response.notFound(body: Body.fromString('Media not found.'));
    }

    final owner = await UserProfile.db.findById(
      session,
      submission.userProfileId,
    );
    final isPubliclyVisible =
        submission.status == SubmissionStatus.approved &&
        submission.isPublicConsent &&
        owner != null &&
        !owner.isSuspended &&
        owner.publicAchievementsOptIn;

    if (!isPubliclyVisible) {
      final authUserId = session.authenticated?.authUserId;
      if (authUserId == null) {
        return Response.forbidden(body: Body.fromString('Not authorized.'));
      }
      final caller = await UserProfile.db.findFirstRow(
        session,
        where: (t) => t.authUserId.equals(authUserId),
      );
      if (submission.authUserId != authUserId && !(caller?.isAdmin ?? false)) {
        return Response.forbidden(body: Body.fromString('Not authorized.'));
      }
    }

    final ByteData fileData = await session.storage.retrieveFile(
      storageId: 'private',
      path: path,
    );
    final bytes = fileData.buffer.asUint8List(
      fileData.offsetInBytes,
      fileData.lengthInBytes,
    );
    final ext = path.split('.').last.toLowerCase();
    final mime = switch (ext) {
      'png' => MimeType('image', 'png'),
      'webp' => MimeType('image', 'webp'),
      _ => MimeType('image', 'jpeg'),
    };

    return Response.ok(
      body: Body.fromData(bytes, mimeType: mime),
    );
  }
}

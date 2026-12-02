import 'dart:io';

import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../config/error_handler/guard_supabase.dart';

@LazySingleton()
class SupabaseStorageService {
  final SupabaseClient _client;
  new(this._client);

  /// Builds a bucket-relative storage path scoped to [userId].
  ///
  /// Example: `user_123/prescriptions/1733170000000.pdf`
  String buildPath({
    required String userId,
    required File file,
    String? folder,
    String? fileName,
  }) {
    final ext = _extractExtension(file.path);
    final baseName = fileName ?? DateTime.now().microsecondsSinceEpoch.toString();
    final name = ext.isEmpty ? baseName : '$baseName.$ext';
    final cleanFolder = folder?.replaceAll(RegExp(r'^/+|/+$'), '');
    return (cleanFolder == null || cleanFolder.isEmpty) ? '$userId/$name' : '$userId/$cleanFolder/$name';
  }

  /// Uploads [file] to [bucket] at [path] and returns the bucket-relative [path].
  Future<String> uploadFile({
    required String bucket,
    required String path,
    required File file,
    bool upsert = false,
  }) => guardSupabase(() async {
    await _client.storage
        .from(bucket)
        .upload(
          path,
          file,
          fileOptions: FileOptions(upsert: upsert),
        );
    return path;
  });

  /// Replaces an existing file at [path] in [bucket] and returns [path].
  Future<String> updateFile({
    required String bucket,
    required String path,
    required File file,
  }) => guardSupabase(() async {
    await _client.storage.from(bucket).update(path, file);
    return path;
  });

  /// Returns a public URL for files in a public [bucket].
  String getPublicUrl({
    required String bucket,
    required String path,
  }) => _client.storage.from(bucket).getPublicUrl(path);

  /// Generates a temporary signed URL for files in a private [bucket].
  Future<String> getSignedUrl({
    required String bucket,
    required String path,
    int expiresInSeconds = 3600,
  }) => guardSupabase(
    () => _client.storage.from(bucket).createSignedUrl(path, expiresInSeconds),
  );

  Future<void> deleteFile({
    required String bucket,
    required String path,
  }) => guardSupabase(() async {
    await _client.storage.from(bucket).remove([path]);
  });

  String _extractExtension(String filePath) {
    final fileName = filePath.split(RegExp(r'[/\\]')).last;
    final dotIndex = fileName.lastIndexOf('.');
    if (dotIndex <= 0 || dotIndex == fileName.length - 1) return '';
    return fileName.substring(dotIndex + 1).toLowerCase();
  }
}

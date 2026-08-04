import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../../../core/storage/prefs_storage.dart';
import '../../user/data/user_api.dart';

class ProfilePhotoController extends Notifier<File?> {

  String? get _userId => ref.read(currentUserProvider).value?.id;

  @override
  File? build() {
    _discardLegacyPhoto();

    final userId = ref.watch(currentUserProvider).value?.id;
    if (userId == null) return null;

    final path = ref.read(prefsStorageProvider).readProfilePhotoPath(userId);
    if (path == null) return null;
    final file = File(path);

    return file.existsSync() ? file : null;
  }

  Future<bool> pick() async {
    final userId = _userId;
    if (userId == null) return false;

    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,

      maxWidth: 512,
      maxHeight: 512,
      imageQuality: 85,
    );
    if (picked == null) return false;

    final dir = await getApplicationDocumentsDirectory();
    final target = File('${dir.path}/profile_photo_$userId.jpg');
    await File(picked.path).copy(target.path);

    await ref.read(prefsStorageProvider).writeProfilePhotoPath(userId, target.path);

    await _evictCache(target);
    state = target;
    return true;
  }

  Future<void> remove() async {
    final userId = _userId;
    final current = state;
    if (current != null && current.existsSync()) {
      await current.delete();
      await _evictCache(current);
    }
    if (userId != null) {
      await ref.read(prefsStorageProvider).clearProfilePhotoPath(userId);
    }
    state = null;
  }

  void _discardLegacyPhoto() {
    final prefs = ref.read(prefsStorageProvider);
    final legacy = prefs.readLegacyProfilePhotoPath();
    if (legacy == null) return;
    final file = File(legacy);

    if (file.existsSync()) file.deleteSync();
    prefs.clearLegacyProfilePhotoPath();
  }

  Future<void> _evictCache(File file) => FileImage(file).evict();
}

final profilePhotoProvider =
    NotifierProvider<ProfilePhotoController, File?>(ProfilePhotoController.new);
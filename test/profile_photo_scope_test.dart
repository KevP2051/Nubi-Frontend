import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:nubi/core/storage/prefs_storage.dart';
import 'package:nubi/features/settings/application/profile_photo_controller.dart';
import 'package:nubi/features/user/data/models/user_response.dart';
import 'package:nubi/features/user/data/user_api.dart';

/// The photo never leaves the device, but a device is shared. One unscoped key
/// meant whoever signed in next wore the previous account's face.
UserResponse _user(String id) => UserResponse(
      id: id,
      email: '$id@nubi.app',
      fullName: id,
      createdAt: '2026-07-27',
    );

Future<ProviderContainer> _containerFor(
  UserResponse? user, {
  Map<String, Object> stored = const {},
}) async {
  SharedPreferences.setMockInitialValues(stored);
  final prefs = await SharedPreferences.getInstance();
  return ProviderContainer(
    overrides: [
      prefsStorageProvider.overrideWithValue(PrefsStorage(prefs)),
      // A pending future stands in for "signed out": that is what the provider
      // looks like before anyone has signed in.
      if (user == null)
        currentUserProvider
            .overrideWith((ref) => Completer<UserResponse>().future)
      else
        currentUserProvider.overrideWith((ref) async => user),
    ],
  );
}

void main() {
  late Directory temp;
  late File anaPhoto;

  setUp(() {
    temp = Directory.systemTemp.createTempSync('nubi_photo_test');
    anaPhoto = File('${temp.path}/profile_photo_ana.jpg')
      ..writeAsBytesSync([0xFF, 0xD8, 0xFF]);
  });

  tearDown(() => temp.deleteSync(recursive: true));

  test('a photo belongs to the account that set it', () async {
    final stored = {'nubi.profile_photo_path.ana': anaPhoto.path};

    final ana = await _containerFor(_user('ana'), stored: stored);
    addTearDown(ana.dispose);
    // The controller reads the user, so it has to resolve before the photo does.
    await ana.read(currentUserProvider.future);
    expect(ana.read(profilePhotoProvider)?.path, anaPhoto.path);

    final beto = await _containerFor(_user('beto'), stored: stored);
    addTearDown(beto.dispose);
    await beto.read(currentUserProvider.future);
    expect(beto.read(profilePhotoProvider), isNull,
        reason: "beto must not be shown ana's face");
  });

  test('no photo while there is no account to attribute it to', () async {
    final container = await _containerFor(
      null,
      stored: {'nubi.profile_photo_path.ana': anaPhoto.path},
    );
    addTearDown(container.dispose);

    expect(container.read(profilePhotoProvider), isNull);
  });

  test('the pre-scoping photo is discarded, not inherited', () async {
    final orphan = File('${temp.path}/profile_photo.jpg')
      ..writeAsBytesSync([0xFF, 0xD8, 0xFF]);

    final container = await _containerFor(
      _user('ana'),
      stored: {'nubi.profile_photo_path': orphan.path},
    );
    addTearDown(container.dispose);
    await container.read(currentUserProvider.future);

    expect(container.read(profilePhotoProvider), isNull);
    expect(orphan.existsSync(), isFalse);
    expect(container.read(prefsStorageProvider).readLegacyProfilePhotoPath(),
        isNull);
  });
}

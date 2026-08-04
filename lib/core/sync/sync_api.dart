import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../network/api_client.dart';
import 'models/sync_changes.dart';

class SyncApi {
  SyncApi(this._client);
  final ApiClient _client;

  Future<SyncChangesResponse> changes({String? since, int limit = 500}) =>
      _client.get(
        '/sync/changes',
        query: {'since': ?since, 'limit': limit},
        decoder: (d) => SyncChangesResponse.fromJson(d! as Map<String, dynamic>),
      );
}

final syncApiProvider =
    Provider<SyncApi>((ref) => SyncApi(ref.read(apiClientProvider)));
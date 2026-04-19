// lib/services/user_provider.dart
import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import 'api_service.dart';
import 'cache_service.dart';

class UserProvider extends ChangeNotifier {
  final _api   = ApiService();
  final _cache = CacheService();

  UserModel? _user;
  bool  _loading   = false;
  bool  _fromCache = false;
  String? _error;

  UserModel? get user      => _user;
  bool  get isLoading      => _loading;
  bool  get isFromCache    => _fromCache;
  String? get error        => _error;

  Future<void> fetchProfile() async {
    _loading = true;
    _error   = null;
    notifyListeners();

    try {
      final res  = await _api.getUserProfile();
      final data = res['data'] as Map<String, dynamic>;
      _user      = UserModel.fromJson(data);
      _fromCache = false;
      await _cache.saveProfile(data);
    } catch (e) {
      // Fallback to cache
      final cached = _cache.loadProfile();
      if (cached != null) {
        _user      = UserModel.fromJson(cached);
        _fromCache = true;
      } else {
        _error = 'Could not load profile. Check your connection.';
      }
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> submitUpdateRequest({
    required String name,
    required String bloodGroup,
    required String dob,
    required String group,
  }) async {
    try {
      await _api.submitUpdateRequest({
        'name':       name,
        'bloodGroup': bloodGroup,
        'dob':        dob,
        'group':      group,
      });
      // Optimistically update local state with pending flag
      _user = _user?.copyWith(name: name, bloodGroup: bloodGroup, dob: dob, group: group);
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Failed to submit update: $e';
      notifyListeners();
      return false;
    }
  }
}

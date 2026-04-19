// lib/services/salary_provider.dart
import 'package:flutter/foundation.dart';
import '../models/salary_model.dart';
import 'api_service.dart';
import 'cache_service.dart';

class SalaryProvider extends ChangeNotifier {
  final _api   = ApiService();
  final _cache = CacheService();

  List<SalaryModel> _salaries  = [];
  bool  _loading   = false;
  bool  _fromCache = false;
  String? _error;

  List<SalaryModel> get salaries   => _salaries;
  bool              get isLoading  => _loading;
  bool              get isFromCache=> _fromCache;
  String?           get error      => _error;

  Future<void> fetchSalaryList() async {
    _loading = true;
    _error   = null;
    notifyListeners();

    try {
      final res  = await _api.getSalaryList();
      _salaries  = (res['data'] as List)
                       .map((e) => SalaryModel.fromJson(e as Map<String, dynamic>))
                       .toList();
      _fromCache = false;
      await _cache.saveSalaryList(res['data'] as List);
    } catch (e) {
      final cached = _cache.loadSalaryList();
      if (cached != null) {
        _salaries  = cached
            .map((e) => SalaryModel.fromJson(e as Map<String, dynamic>))
            .toList();
        _fromCache = true;
      } else {
        _error = 'Could not load salary data. Check your connection.';
      }
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}

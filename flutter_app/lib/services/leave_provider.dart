// lib/services/leave_provider.dart
import 'package:flutter/foundation.dart';
import '../models/leave_model.dart';
import 'api_service.dart';
import 'cache_service.dart';

class LeaveProvider extends ChangeNotifier {
  final _api   = ApiService();
  final _cache = CacheService();

  LeaveBalance? _balance;
  List<LeaveRecord> _history = [];
  bool  _loading   = false;
  bool  _fromCache = false;
  String? _error;

  LeaveBalance?      get balance    => _balance;
  List<LeaveRecord>  get history    => _history;
  bool               get isLoading  => _loading;
  bool               get isFromCache=> _fromCache;
  String?            get error      => _error;

  Future<void> fetchAll() async {
    _loading = true;
    _error   = null;
    notifyListeners();

    try {
      final balRes  = await _api.getLeaveBalance();
      final histRes = await _api.getLeaveHistory();

      _balance   = LeaveBalance.fromJson(balRes['data'] as Map<String, dynamic>);
      _history   = (histRes['data'] as List)
                       .map((e) => LeaveRecord.fromJson(e as Map<String, dynamic>))
                       .toList();
      _fromCache = false;

      await _cache.saveLeaveBalance(balRes['data'] as Map<String, dynamic>);
      await _cache.saveLeaveHistory(histRes['data'] as List);
    } catch (e) {
      final cachedBal  = _cache.loadLeaveBalance();
      final cachedHist = _cache.loadLeaveHistory();

      if (cachedBal != null) _balance = LeaveBalance.fromJson(cachedBal);
      if (cachedHist != null) {
        _history = cachedHist
            .map((e) => LeaveRecord.fromJson(e as Map<String, dynamic>))
            .toList();
      }
      _fromCache = cachedBal != null || cachedHist != null;
      if (!_fromCache) _error = 'Could not load leave data. Check your connection.';
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}

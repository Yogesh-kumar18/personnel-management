// lib/services/cache_service.dart
import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../utils/app_constants.dart';

class CacheService {
  static final CacheService _instance = CacheService._internal();
  factory CacheService() => _instance;
  CacheService._internal();

  late Box _box;

  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox('personnel_cache');
  }

  // ── Save ─────────────────────────────────────────────────

  Future<void> saveProfile(Map<String, dynamic> data) async {
    await _box.put(AppConstants.cachedProfile, jsonEncode(data));
    await _box.put(AppConstants.lastSyncKey, DateTime.now().toIso8601String());
  }

  Future<void> saveLeaveBalance(Map<String, dynamic> data) async {
    await _box.put(AppConstants.cachedLeaveBalance, jsonEncode(data));
  }

  Future<void> saveLeaveHistory(List<dynamic> data) async {
    await _box.put(AppConstants.cachedLeaveHistory, jsonEncode(data));
  }

  Future<void> saveSalaryList(List<dynamic> data) async {
    await _box.put(AppConstants.cachedSalaryList, jsonEncode(data));
  }

  // ── Load ─────────────────────────────────────────────────

  Map<String, dynamic>? loadProfile() {
    final raw = _box.get(AppConstants.cachedProfile);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  Map<String, dynamic>? loadLeaveBalance() {
    final raw = _box.get(AppConstants.cachedLeaveBalance);
    if (raw == null) return null;
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  List<dynamic>? loadLeaveHistory() {
    final raw = _box.get(AppConstants.cachedLeaveHistory);
    if (raw == null) return null;
    return jsonDecode(raw) as List<dynamic>;
  }

  List<dynamic>? loadSalaryList() {
    final raw = _box.get(AppConstants.cachedSalaryList);
    if (raw == null) return null;
    return jsonDecode(raw) as List<dynamic>;
  }

  String? getLastSync() => _box.get(AppConstants.lastSyncKey);

  Future<void> clearAll() => _box.clear();
}

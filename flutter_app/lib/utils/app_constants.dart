// lib/utils/app_constants.dart

class AppConstants {
  // ─── API Base URL ───────────────────────────────────────────
  // Android Emulator: use 10.0.2.2 (maps to host machine localhost)
  // Physical Device:  use your PC local IP e.g. http://192.168.1.42:8080/api
  // Chrome/Web:       use http://localhost:8080/api
  static const String baseUrl = 'http://10.0.2.2:8080/api';

  // ─── Hive Box Names ─────────────────────────────────────────
  static const String userBox     = 'user_box';
  static const String leaveBox    = 'leave_box';
  static const String salaryBox   = 'salary_box';

  // ─── Cache Keys ─────────────────────────────────────────────
  static const String cachedProfile      = 'cached_profile';
  static const String cachedLeaveBalance = 'cached_leave_balance';
  static const String cachedLeaveHistory = 'cached_leave_history';
  static const String cachedSalaryList   = 'cached_salary_list';
  static const String lastSyncKey        = 'last_sync';

  // ─── UI ──────────────────────────────────────────────────────
  static const String appName = 'Personnel Management';
}

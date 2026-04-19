// lib/services/api_service.dart
import 'package:dio/dio.dart';
import '../utils/app_constants.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  late final Dio _dio;

  ApiService._internal() {
    _dio = Dio(BaseOptions(
      baseUrl:        AppConstants.baseUrl,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      sendTimeout:    const Duration(seconds: 15),
      headers: {
        'Content-Type': 'application/json',
        'Accept':        'application/json',
      },
    ));

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        print('[API] ${options.method} ${options.path}');
        return handler.next(options);
      },
      onResponse: (response, handler) {
        print('[API] ${response.statusCode} ${response.requestOptions.path}');
        return handler.next(response);
      },
      onError: (DioException e, handler) {
        print('[API ERROR] ${e.type}: ${e.message}');
        return handler.next(e);
      },
    ));
  }

  Future<Map<String, dynamic>> getUserProfile() async {
    final res = await _dio.get('/user/profile');
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> submitUpdateRequest(Map<String, dynamic> body) async {
    final res = await _dio.put('/user/update-request', data: body);
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getLeaveBalance() async {
    final res = await _dio.get('/leave/balance');
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getLeaveHistory() async {
    final res = await _dio.get('/leave/history');
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getSalaryList() async {
    final res = await _dio.get('/salary/list');
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getSalaryById(int id) async {
    final res = await _dio.get('/salary/download/$id');
    return res.data as Map<String, dynamic>;
  }
}

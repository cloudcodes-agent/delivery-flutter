import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../config.dart';

class ApiClient {
  final Dio _dio;
  ApiClient._(this._dio);

  static Future<ApiClient> create() async {
    final dio = Dio(BaseOptions(baseUrl: AppConfig.apiBase));
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');
    if (token != null) {
      dio.options.headers['Authorization'] = 'Bearer $token';
    }
    return ApiClient._(dio);
  }

  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
    _dio.options.headers['Authorization'] = 'Bearer $token';
  }

  // Auth
  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await _dio.post('/auth/login', data: {'email': email, 'password': password});
    return Map<String, dynamic>.from(res.data);
  }

  Future<Map<String, dynamic>> register(String email, String name, String password) async {
    final res = await _dio.post('/auth/register', data: {'email': email, 'name': name, 'password': password});
    return Map<String, dynamic>.from(res.data);
  }

  // Orders
  Future<List<dynamic>> listOrders() async {
    final res = await _dio.get('/orders');
    return List<dynamic>.from(res.data);
  }

  Future<Map<String, dynamic>> createBid(String orderId, double amount, String userId) async {
    final res = await _dio.post('/bids', data: {'orderId': orderId, 'userId': userId, 'amount': amount});
    return Map<String, dynamic>.from(res.data);
  }

  Future<Map<String, dynamic>> updateBid(String bidId, double amount) async {
    final res = await _dio.patch('/bids/$bidId', data: {'amount': amount});
    return Map<String, dynamic>.from(res.data);
  }

  Future<Map<String, dynamic>> setOrderStatus(String orderId, String status) async {
    final res = await _dio.patch('/orders/$orderId/status', data: {'status': status});
    return Map<String, dynamic>.from(res.data);
  }

  // Wallets
  Future<Map<String, dynamic>> getWallet(String userId) async {
    final res = await _dio.get('/wallets/$userId');
    return Map<String, dynamic>.from(res.data);
  }

  Future<Map<String, dynamic>> updateWallet(String userId, {double? balance, double? escrow}) async {
    final res = await _dio.patch('/wallets/$userId', data: {
      if (balance != null) 'balance': balance,
      if (escrow != null) 'escrow': escrow,
    });
    return Map<String, dynamic>.from(res.data);
  }
}

import 'dart:convert';
import 'dart:io'; // Dùng để kiểm tra nền tảng
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

class AuthService extends GetxService {
  // -----------------------------------------------------------------
  // LƯU Ý VỀ BASE URL:
  // - Dùng 10.0.2.2 cho Máy ảo Android (để trỏ về localhost của máy tính)
  // - Dùng localhost cho Máy ảo iOS hoặc web/desktop
  // -----------------------------------------------------------------
  final String _baseUrl = Platform.isAndroid
      ? 'http://10.0.2.2:5000/api/v1' // Port 5000 của Node.js
      : 'http://localhost:5000/api/v1';

  final _headers = {'Content-Type': 'application/json'};

  /// [API Đăng ký] - Gọi POST /api/v1/auth/register
  Future<Map<String, dynamic>> register(
      String fullName, String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/register'),
        headers: _headers,
        body: jsonEncode({
          'fullName': fullName,
          'username': username,
          'password': password,
        }),
      );
      return _handleResponse(response);
    } catch (e) {
      // Lỗi mạng hoặc server không phản hồi
      throw Exception('Không thể kết nối đến server. Vui lòng thử lại.');
    }
  }

  /// [API Đăng nhập] - Gọi POST /api/v1/auth/login
  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: _headers,
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );
      return _handleResponse(response);
    } catch (e) {
      throw Exception('Không thể kết nối đến server. Vui lòng thử lại.');
    }
  }

  /// [API Đăng nhập/Đăng ký bằng SĐT] - Gọi POST /api/v1/auth/phone
  /// API này nhận Firebase ID Token (sau khi user xác thực OTP thành công)
  /// và trả về API Token của server bạn.
  Future<Map<String, dynamic>> loginOrRegisterWithPhoneToken(
      String firebaseToken) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/phone'),
        headers: _headers,
        body: jsonEncode({'token': firebaseToken}),
      );
      return _handleResponse(response);
    } catch (e) {
      throw Exception('Không thể kết nối đến server. Vui lòng thử lại.');
    }
  }

  /// Hàm xử lý response chung
  Map<String, dynamic> _handleResponse(http.Response response) {
    final body = jsonDecode(response.body);

    if (response.statusCode == 200 || response.statusCode == 201) {
      // Thành công, trả về dữ liệu (VD: { "token": "...", "user": {...} })
      return body;
    } else {
      // Thất bại, ném ra lỗi với message từ server
      // (VD: { "message": "Tên tài khoản đã tồn tại" })
      throw Exception(body['message'] ?? 'Đã xảy ra lỗi không xác định');
    }
  }
}
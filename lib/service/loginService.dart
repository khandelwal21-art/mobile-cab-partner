import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginService extends GetxService {
  final String baseUrl = 'https://mobilecabpartner.com/api';

  Future<Map<String, dynamic>> loginWithPhone(String phone) async {

    final url = Uri.parse('$baseUrl/login');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json'
      },
      body: jsonEncode(
          {
            'phone': phone
          }
          ),
    );
    if (response.statusCode == 200) {
      // Successful login
      print(response.body);
      return jsonDecode(response.body);
    } else {
      // Error
      throw Exception(jsonDecode(response.body)['message'] ?? 'Login failed');
    }
  }

  Future<Map<String, dynamic>> loginCheckWithOtp(String phone,String otp) async {

    final url = Uri.parse('$baseUrl/login_check');
    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json'
      },
      body: jsonEncode(
          {
            'phone': phone,
            'current_otp':otp
          }
      ),
    );
    print('Response status: ${response.statusCode}');
    if (response.statusCode == 200) {
      // Successful login
      print(response.body);
      return jsonDecode(response.body);
    } else {
      // Error
      throw Exception(jsonDecode(response.body)['message'] ?? 'Login failed');
    }
  }
}

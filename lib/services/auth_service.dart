import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  // Replace with your backend base URL
  static const String baseUrl = "https://your-api.com";

  /// Login API
  static Future<bool> login(String emailOrUsername, String password) async {
    final url = Uri.parse('$baseUrl/login'); // Replace with actual endpoint

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email_or_username': emailOrUsername, // Change key if needed
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      // Assuming your backend returns {"success": true} on successful login
      return data['success'] ?? false;
    } else {
      throw Exception('Login failed: ${response.body}');
    }
  }

  /// Signup API (optional)
  static Future<Map<String, dynamic>> signup(
      String name, String email, String password) async {
    final url = Uri.parse('$baseUrl/signup'); // Replace with actual endpoint

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Signup failed: ${response.body}');
    }
  }

  /// Forgot Password API (optional)
  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    final url = Uri.parse('$baseUrl/forgot-password'); // Replace with actual endpoint

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Forgot password failed: ${response.body}');
    }
  }
}


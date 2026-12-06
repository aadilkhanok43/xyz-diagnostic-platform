import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://10.0.2.2:5000/api',
  );

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('xyz_phleb_token');
  }

  static Future<void> setToken(String? token) async {
    final prefs = await SharedPreferences.getInstance();
    if (token == null) {
      await prefs.remove('xyz_phleb_token');
    } else {
      await prefs.setString('xyz_phleb_token', token);
    }
  }

  static Future<Map<String, dynamic>> login(String identifier, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'identifier': identifier, 'password': password}),
    );
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    if (res.statusCode != 200) {
      throw Exception(data['error'] ?? 'Login failed');
    }
    final user = data['user'] as Map<String, dynamic>;
    if (user['role'] != 'PHLEBOTOMIST') {
      throw Exception('Access restricted to PHLEBOTOMIST accounts only.');
    }
    await setToken(data['token'] as String);
    return data;
  }

  static Future<Map<String, dynamic>> fetchAssignments() async {
    final token = await getToken();
    final res = await http.get(
      Uri.parse('$baseUrl/phlebotomist/assignments'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (res.statusCode != 200) throw Exception('Failed to load assignments');
    return jsonDecode(res.body) as Map<String, dynamic>;
  }

  static Future<void> acceptAssignment(String bookingId) async {
    final token = await getToken();
    final res = await http.post(
      Uri.parse('$baseUrl/phlebotomist/assignments/$bookingId/accept'),
      headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'},
    );
    if (res.statusCode != 200) throw Exception('Unable to accept booking');
  }

  static Future<void> collectSample({
    required String bookingId,
    required String barcode,
    required bool customerConfirmed,
    required double cashCollected,
    String notes = '',
  }) async {
    final token = await getToken();
    final res = await http.post(
      Uri.parse('$baseUrl/phlebotomist/assignments/$bookingId/collect-sample'),
      headers: {'Authorization': 'Bearer $token', 'Content-Type': 'application/json'},
      body: jsonEncode({
        'barcode': barcode,
        'customerConfirmed': customerConfirmed,
        'cashCollected': cashCollected,
        'notes': notes,
      }),
    );
    if (res.statusCode != 201) {
      final err = jsonDecode(res.body);
      throw Exception(err['error'] ?? 'Sample submission failed');
    }
  }

  static Future<List<dynamic>> fetchHistory() async {
    final token = await getToken();
    final res = await http.get(
      Uri.parse('$baseUrl/phlebotomist/history'),
      headers: {'Authorization': 'Bearer $token'},
    );
    if (res.statusCode != 200) throw Exception('Failed to load history');
    final data = jsonDecode(res.body) as Map<String, dynamic>;
    return data['history'] as List<dynamic>;
  }
}

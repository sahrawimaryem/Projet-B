import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Use the correct base URL pointing to your backend
  static const String baseUrl = 'http://192.168.0.134:3000/api/users';

  static Future<Map<String, dynamic>> registerUser({
    required String name,
    required String email,
    required String age,
    required String illness,
  }) async {
    final url = Uri.parse('$baseUrl/register'); // only append /register here

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'name': name,
          'email': email,
          'age': int.tryParse(age) ?? 0,
          'illness': illness,
        }),
      );

      if (response.statusCode == 201) {
        return {'success': true, 'data': jsonDecode(response.body)};
      } else {
        return {
          'success': false,
          'message':
              jsonDecode(response.body)['message'] ?? 'Unknown server error',
        };
      }
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }
}

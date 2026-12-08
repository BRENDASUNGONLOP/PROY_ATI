import 'dart:convert';
import 'package:http/http.dart' as http;

class ChatService {
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://127.0.0.1:8001',
  );

  Future<Map<String, dynamic>> preguntar({
    required String userId,
    required String pregunta,
  }) async {
    final url = Uri.parse('$baseUrl/chat');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'user_id': userId,
        'pregunta': pregunta,
      }),
    ).timeout(const Duration(minutes: 11));

    if (response.statusCode == 200) {
      return jsonDecode(
        utf8.decode(response.bodyBytes),
      ) as Map<String, dynamic>;
    }

    throw Exception(
      'Error del servidor: ${response.statusCode}',
    );
  }
}
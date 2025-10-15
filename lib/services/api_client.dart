import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl;
  ApiClient(this.baseUrl);

  Future<Map<String, dynamic>> claimPairing(String token) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/pairing/claim'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'token': token}),
    );
    if (res.statusCode == 200) return jsonDecode(res.body);
    throw Exception('Pairing failed: ${res.statusCode}');
  }
}

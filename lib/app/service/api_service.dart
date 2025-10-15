import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../config/app_config.dart';

class ApiService {
  static const String baseUrl = AppConfig.apiBaseUrl;

  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  Future<Map<String, String>> get authHeaders async {
    final token = await getToken();
    return {...headers, if (token != null) 'Authorization': 'Bearer $token'};
  }

  Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // ===============================
  // Auth
  // ===============================
  Future<Map<String, dynamic>> register({
    required int id,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: headers,
        body: jsonEncode({
          'Id': id,
          'email': email,
          'password': password,
          'password_confirmation': passwordConfirmation,
        }),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 201 && data['success'] == true) {
        await saveToken(data['data']['access_token']);
      }

      return {
        'success': data['success'] ?? false,
        'message': data['message'] ?? 'Erreur inconnue',
        'data': data['data'],
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Erreur de connexion: ${e.toString()}',
        'statusCode': 0,
      };
    }
  }

  Future<Map<String, dynamic>> login({
    required int id,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: headers,
        body: jsonEncode({'Id': id, 'password': password}),
      );

      final data = jsonDecode(response.body);
      if (response.statusCode == 200 && data['success'] == true) {
        await saveToken(data['data']['access_token']);
      }

      return {
        'success': data['success'] ?? false,
        'message': data['message'] ?? 'Erreur inconnue',
        'data': data['data'],
        'statusCode': response.statusCode,
        'errors': data['errors'],
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Erreur de connexion: ${e.toString()}',
        'statusCode': 0,
      };
    }
  }

  // ===============================
  // IV-SAFE : Claim Device
  // ===============================
  Future<Map<String, dynamic>> claimDevice(
    String token,
    String deviceId,
    String role,
  ) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/pairing/claim'),
        headers: headers,
        body: jsonEncode({'token': token, 'deviceId': deviceId, 'role': role}),
      );

      final data = jsonDecode(response.body);
      return {
        'success': data['ok'] ?? false,
        'upid': data['assignedUpid'],
        'message': data['message'] ?? '',
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'message': e.toString(), 'statusCode': 0};
    }
  }

  // ===============================
  // Envoi d'une mesure
  // ===============================
  Future<Map<String, dynamic>> sendMeasurement({
    required String source,
    double? temperature,
    int? heartRate,
    String? bloodPressure,
    int? respRate,
    double? flowRate,
    double? pressure,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final myDeviceUuid = prefs.getString('deviceId') ?? "unknown";
    final upid = prefs.getString('upid');

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/measurements'),
        headers: headers,
        body: jsonEncode({
          'deviceId': myDeviceUuid,
          'upid': upid,
          'source': source,
          'temperature': temperature,
          'heart_rate': heartRate,
          'blood_pressure': bloodPressure,
          'resp_rate': respRate,
          'flow_rate': flowRate,
          'pressure': pressure,
        }),
      );
      final data = jsonDecode(response.body);
      return {
        'success': data['success'] ?? (response.statusCode == 201),
        'message': data['message'] ?? '',
        'data': data['data'],
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {'success': false, 'message': e.toString(), 'statusCode': 0};
    }
  }

  Future<Map<String, dynamic>> getPressure() async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/pressures/latest"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['data'] != null) {
          return Map<String, dynamic>.from(data['data']);
        } else {
          throw Exception("Réponse invalide: $data");
        }
      } else {
        throw Exception("Erreur API: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur réseau: $e");
    }
  }

  // recuperation des données depuis le dispositif
  // Future<Map<String, dynamic>> getDispositif(int id) async {
  //   try {
  //     final response = await http.get(Uri.parse("$baseUrl/dispositifs/$id"));

  //     if (response.statusCode == 200) {
  //       final data = jsonDecode(response.body);
  //       if (data['data'] != null) {
  //         return Map<String, dynamic>.from(data['data']);
  //       } else {
  //         throw Exception("Réponse invalide: $data");
  //       }
  //     } else {
  //       throw Exception("Erreur API: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Erreur réseau: $e");
  //   }
  // }

  Future<Map<String, dynamic>> getDispositif(int id) async {
    try {
      final response = await http.get(Uri.parse("$baseUrl/dispositifs/$id"));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['data'] != null) {
          return Map<String, dynamic>.from(data['data']);
        } else {
          // ✅ Corrige : retourne tout le JSON si pas de clé "data"
          return Map<String, dynamic>.from(data);
        }
      } else {
        throw Exception("Erreur API: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Erreur réseau: $e");
    }
  }

  // ===============================
  // User
  // ===============================
  Future<Map<String, dynamic>> getUserInfo() async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user'),
        headers: await authHeaders,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return Map<String, dynamic>.from(data['data']['user'] ?? {});
      }
      return {};
    } catch (e) {
      return {};
    }
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    if (token == null) return false;
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/user'),
        headers: await authHeaders,
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['success'] == true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  // ===============================
  // Logout
  // ===============================
  Future<Map<String, dynamic>> logout() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: await authHeaders,
      );

      final data = jsonDecode(response.body);

      if (data['success'] == true) {
        await removeToken(); // On supprime le token local
      }

      return {
        'success': data['success'] ?? false,
        'message': data['message'] ?? 'Erreur inconnue',
        'statusCode': response.statusCode,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Erreur de déconnexion: ${e.toString()}',
        'statusCode': 0,
      };
    }
  }

  // ===============================
  // Dashboard, Patients, Commandes
  // (bouchons pour éviter erreurs)
  // ===============================
  Future<Map<String, dynamic>> getDashboardOverview() async {
    throw UnimplementedError(
      "getDashboardOverview() n’est pas encore implémentée",
    );
  }

  Future<Map<String, dynamic>> getPatientMeasures(int patientId) async {
    throw UnimplementedError(
      "getPatientMeasures() n’est pas encore implémentée",
    );
  }

  Future<Map<String, dynamic>> createCommande({
    required int patientId,
    required String typeCommande,
    Map<String, dynamic>? parametres,
  }) async {
    throw UnimplementedError("createCommande() n’est pas encore implémentée");
  }

  Future<Map<String, dynamic>> emergencyStop(
    int patientId, {
    String? raison,
  }) async {
    throw UnimplementedError("emergencyStop() n’est pas encore implémentée");
  }

  Future<Map<String, dynamic>> createPatient(Map<String, dynamic> data) async {
    throw UnimplementedError("createPatient() n’est pas encore implémentée");
  }

  Future<Map<String, dynamic>> addMeasure(
    int patientId,
    Map<String, dynamic> data,
  ) async {
    throw UnimplementedError("addMeasure() n’est pas encore implémentée");
  }
}

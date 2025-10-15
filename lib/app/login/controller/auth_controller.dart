import 'package:appli_iv_save/app/models/user.dart';
import 'package:appli_iv_save/app/service/api_service.dart';
import 'package:flutter/material.dart';

class AuthController extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  User? _user;
  bool _isLoggedIn = false;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  User? get user => _user;
  bool get isLoggedIn => _isLoggedIn;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // CORRECTION 1: Méthode pour vérifier le statut d'authentification
  Future<void> checkAuthStatus() async {
    _setLoading(true);

    try {
      final isLoggedIn = await _apiService.isLoggedIn();

      if (isLoggedIn) {
        final result = await _apiService.getUserInfo();
        if (result['success'] == true) {
          _user = User.fromJson(result['data']['user']);
          _isLoggedIn = true;
        } else {
          _isLoggedIn = false;
          _user = null;
        }
      } else {
        _isLoggedIn = false;
        _user = null;
      }
    } catch (e) {
      _isLoggedIn = false;
      _user = null;
      _errorMessage = 'Erreur lors de la vérification du statut: $e';
    }

    _setLoading(false);
  }

  // CORRECTION 2: Méthode de connexion améliorée
  Future<bool> login(int id, String password) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _apiService.login(id: id, password: password);

      print('Résultat login: $result'); // Debug

      if (result['success'] == true) {
        _user = User.fromJson(result['data']['user']);
        _isLoggedIn = true;
        _setLoading(false);
        return true;
      } else {
        _errorMessage = result['message'] ?? 'Erreur de connexion';
        _isLoggedIn = false;
        _user = null;
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _errorMessage = 'Erreur lors de la connexion: $e';
      _isLoggedIn = false;
      _user = null;
      _setLoading(false);
      return false;
    }
  }

  // CORRECTION 3: Méthode d'inscription améliorée
  Future<bool> register(
    int id,
    String email,
    String password,
    String passwordConfirmation,
  ) async {
    _setLoading(true);
    _clearError();

    try {
      final result = await _apiService.register(
        id: id,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );

      if (result['success'] == true) {
        _user = User.fromJson(result['data']['user']);
        _isLoggedIn = true;
        _setLoading(false);
        return true;
      } else {
        _errorMessage = result['message'] ?? 'Erreur d\'inscription';
        _setLoading(false);
        return false;
      }
    } catch (e) {
      _errorMessage = 'Erreur lors de l\'inscription: $e';
      _setLoading(false);
      return false;
    }
  }

  // CORRECTION 4: Méthode de déconnexion améliorée
  Future<void> logout() async {
    _setLoading(true);

    try {
      await _apiService.logout();
    } catch (e) {
      print('Erreur lors de la déconnexion: $e');
    }

    _user = null;
    _isLoggedIn = false;
    _clearError();
    _setLoading(false);
  }

  // Méthodes utilitaires privées
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  // CORRECTION 5: Méthode pour effacer les erreurs manuellement
  void clearError() {
    _clearError();
  }
}

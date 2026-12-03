import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';

  // Emails et mots de passe autorisés
  static const _adminEmail = 'admin@senelec.com';
  static const _adminPassword = 'admin123';
  static const _techEmail = 'tech@senelec.com';
  static const _techPassword = 'tech123';

  // Connexion
  static Future<Map<String, dynamic>> login(
    String email,
    String password, {
    required String role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));

    final emailTrim = email.trim().toLowerCase();
    final passwordTrim = password.trim();

    if (role == 'admin' &&
        emailTrim == _adminEmail &&
        passwordTrim == _adminPassword) {
      await saveAuthData('admin_token', {'role': 'admin', 'email': emailTrim});
      return {
        'success': true,
        'role': 'admin',
        'message': 'Connexion admin réussie',
      };
    }
    if (role == 'technicien' &&
        emailTrim == _techEmail &&
        passwordTrim == _techPassword) {
      await saveAuthData('tech_token', {
        'role': 'technicien',
        'email': emailTrim,
      });
      return {
        'success': true,
        'role': 'technicien',
        'message': 'Connexion technicien réussie',
      };
    }
    return {'success': false, 'message': 'Identifiants incorrects'};
  }

  // Sauvegarder les données d'authentification
  static Future<void> saveAuthData(
    String token,
    Map<String, dynamic> userData,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(tokenKey, token);
    await prefs.setString(userKey, json.encode(userData));
  }

  // Déconnexion
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(tokenKey);
    await prefs.remove(userKey);
  }

  // Vérifier si l'utilisateur est connecté
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(tokenKey);
    return token != null && token.isNotEmpty;
  }

  // Obtenir les données utilisateur
  static Future<Map<String, dynamic>?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(userKey);
    if (userData != null) {
      return json.decode(userData);
    }
    return null;
  }
}
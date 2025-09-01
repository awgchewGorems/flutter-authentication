import 'dart:convert';
import 'package:authentication/services/NotificationService.dart';
import 'package:authentication/services/Notificationservice1.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String baseUrl = 'http://localhost:3000/api';
  final BuildContext? context;
  AuthService([this.context]);
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  void _showNotification({
    required String title,
    required String message,
    required NotificationType type,
  }) {
    if (context != null) {
      NotificationService.showNotification(
        context!,
        title: title,
        message: message,
        type: type,
      );
    }
  }

  Future<Map<String, dynamic>> register(Map<String, dynamic> userData) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(userData),
      );

      return json.decode(response.body);
    } catch (error) {
      Notificationservice1.showError("failed to register $error");
      return {'success': false, 'message': 'Network error: $error'};
    }
  }

  Future<Map<String, dynamic>> login(String username, String password) async {
    try {
      _showNotification(
        title: 'login',
        message: 'Attempting to login...',
        type: NotificationType.info,
      );
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'UserName': username, 'Password': password}),
      );

      final result = json.decode(response.body);

      if (result['success'] == true) {
        // Store token and user data
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', result['token']);
        await prefs.setString('userData', json.encode(result['user']));
        await _secureStorage.write(key: 'refreshToken', value: result['token']);
        _showNotification(
          title: 'success',
          message: "Login successfull",
          type: NotificationType.success,
        );
      } else {
        _showNotification(
          title: 'Error',
          message: result['message'] ?? 'Login failed',
          type: NotificationType.error,
        );
      }

      return result;
    } catch (error) {
      _showNotification(
        title: 'Error',
        message: 'Network error $error',
        type: NotificationType.error,
      );
      return {'success': false, 'message': 'Network error: $error'};
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('userData');
    await _secureStorage.delete(key: 'refreshToken');
    _showNotification(
      title: 'Info',
      message: 'Logged out successfully',
      type: NotificationType.info,
    );
  }

  Future<String?> refreshToken(String username) async {
    try {
      final token = await _secureStorage.read(key: 'refreshToken');
      final response = await http.post(
        Uri.parse('$baseUrl/refreshToken'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: json.encode({'UserName': username}),
      );

      final result = json.decode(response.body);

      if (result['success'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('token', result['token']);
        return result['token'];
      }

      return null;
    } catch (error) {
      return null;
    }
  }
}

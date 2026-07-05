import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AppState extends ChangeNotifier {
  final Map<String, dynamic> _variables = {};

  dynamic get(String key) => _variables[key];

  void set(String key, dynamic value) {
    _variables[key] = value;
    notifyListeners();
  }

  Future<void> saveToStorage(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  Future<String?> loadFromStorage(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<dynamic> apiCall({
    required String url,
    required String method,
    Map<String, String>? headers,
    dynamic body,
  }) async {
    try {
      http.Response response;
      final uri = Uri.parse(url);
      final h = headers ?? {'Content-Type': 'application/json'};

      switch (method.toUpperCase()) {
        case 'POST':
          response = await http.post(uri, headers: h, body: jsonEncode(body));
          break;
        case 'PUT':
          response = await http.put(uri, headers: h, body: jsonEncode(body));
          break;
        case 'DELETE':
          response = await http.delete(uri, headers: h);
          break;
        default:
          response = await http.get(uri, headers: h);
      }

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      debugPrint('API Error: $e');
      return null;
    }
  }
}

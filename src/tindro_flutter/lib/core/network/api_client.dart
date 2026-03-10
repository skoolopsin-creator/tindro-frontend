import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../storage/token_storage.dart';
class ApiClient {
  ApiClient._internal();

  static final ApiClient _instance = ApiClient._internal();

  factory ApiClient() => _instance;

  static const baseUrl = "https://tindro-backend.onrender.com";

  String? _token;

  void setToken(String token) {
    _token = token;
  }

  // ---------------- HEADERS ----------------
Map<String, String> _headers() {
  final headers = {
    "Content-Type": "application/json",
    "Accept": "application/json",
  };

  if (_token != null) {
    headers["Authorization"] = "Bearer $_token";
  }

  debugPrint("🔐 TOKEN => $_token");

  return headers;
}
 

  // ---------------- POST ----------------
Future<dynamic> post(
  String path, {
  dynamic data,
  Map<String, String>? query,
}) async {
  final uri = Uri.parse("$baseUrl$path")
      .replace(queryParameters: query);

  final response = await http
      .post(
        uri,
        headers: _headers(),
        body: data != null ? jsonEncode(data) : null,
      )
      .timeout(const Duration(seconds: 30));

  return _processResponse(
    response,
    path: path,
    body: data,
    method: "POST",
    query: query,
  );
}
  // ---------------- GET ----------------
Future<dynamic> get(
  String path, {
  Map<String, String>? query,
}) async {
  final uri = Uri.parse("$baseUrl$path")
      .replace(queryParameters: query);

  final response = await http
      .get(uri, headers: _headers())
      .timeout(const Duration(seconds: 30));

  return _processResponse(
    response,
    path: path,
    body: null,
    method: "GET",
  );
}

  // ---------------- UPLOAD ----------------
 Future<dynamic> upload(String path, File file)
  async {
    final request =
        http.MultipartRequest("POST", Uri.parse("$baseUrl$path"));

    if (_token != null) {
      request.headers["Authorization"] = "Bearer $_token";
    }

    request.files.add(
      await http.MultipartFile.fromPath("file", file.path),
    );

    final streamed = await request.send();
    final response = await http.Response.fromStream(streamed);

    return _handleResponse(response);
  }

  // ---------------- MULTIPART ----------------
  Future<dynamic> multipart(
    String path, {
    required Map<String, File> files,
    required Map<String, String> data,
  }) async {
    final uri = Uri.parse("$baseUrl$path");
    final request = http.MultipartRequest("POST", uri);

    if (_token != null) {
      request.headers["Authorization"] = "Bearer $_token";
    }

    data.forEach((k, v) => request.fields[k] = v);

    for (var entry in files.entries) {
      request.files.add(
        await http.MultipartFile.fromPath(
          entry.key,
          entry.value.path,
        ),
      );
    }

    final streamed = await request.send();
    final response = await http.Response.fromStream(streamed);

    return _handleResponse(response);
  }

  // ---------------- SAFE HANDLER ----------------
 dynamic _handleResponse(http.Response res) {
  debugPrint("🌐 STATUS => ${res.statusCode}");
  debugPrint("🌐 BODY => ${res.body}");

  // Unauthorized → session expired
  if (res.statusCode == 401) {
    throw Exception("Unauthorized");
  }

  // Server error
  if (res.statusCode >= 500) {
    throw Exception("Server Error ${res.statusCode}");
  }

  if (res.body.isEmpty) {
    return {}; // valid empty response
  }

  final decoded = jsonDecode(res.body);

  if (res.statusCode >= 200 && res.statusCode < 300) {
    return decoded;
  }

  throw Exception(
    decoded is Map && decoded["error"] != null
        ? decoded["error"]
        : "API Error ${res.statusCode}",
  );
}
  // ================= CORE HANDLER =================
  Future<dynamic> _processResponse(
    http.Response res, {
    required String path,
    dynamic body,
    required String method,
     Map<String, String>? query,
  }) async {
    debugPrint("🌐 STATUS => ${res.statusCode}");

    // 🔥 401 → try refresh
    if (res.statusCode == 401) {
      final refreshed = await _tryRefresh();

      if (refreshed) {
        return await _retry(path, body, method, query);
      } else {
        await TokenStorage.clear();
        throw Exception("Session expired");
      }
    }

    if (res.body.isEmpty) return {};

    if (res.statusCode >= 200 && res.statusCode < 300) {
      return jsonDecode(res.body);
    }

    throw Exception("API Error ${res.statusCode}");
  }

  // ================= RETRY ORIGINAL REQUEST =================
  Future<dynamic> _retry(
  String path,
  dynamic body,
  String method,
  Map<String, String>? query,
) async {
  debugPrint("🔁 RETRYING REQUEST...");

  final uri = Uri.parse("$baseUrl$path")
      .replace(queryParameters: query);

  if (method == "GET") {
    final response = await http.get(
      uri,
      headers: _headers(),
    );
    return jsonDecode(response.body);
  }

  if (method == "POST") {
    final response = await http.post(
      uri,
      headers: _headers(),
      body: body != null ? jsonEncode(body) : null,
    );
    return jsonDecode(response.body);
  }

  throw Exception("Unsupported method");
}

  // ================= REFRESH TOKEN =================
  Future<bool> _tryRefresh() async {
    final refreshToken = await TokenStorage.readRefreshToken();
    if (refreshToken == null) return false;

    debugPrint("🔄 Trying refresh token...");

    final response = await http.post(
      Uri.parse("$baseUrl/api/auth/refresh"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(refreshToken),
    );

    if (response.statusCode != 200) return false;

    final decoded = jsonDecode(response.body);

    final newAccess = decoded["accessToken"];
    final newRefresh = decoded["refreshToken"];

    await TokenStorage.saveTokens(
      accessToken: newAccess,
      refreshToken: newRefresh,
    );

    _token = newAccess;

    debugPrint("✅ Token refreshed");

    return true;
  }

}

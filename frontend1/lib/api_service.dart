import 'dart:convert';
import 'package:http/http.dart' as http;

/// Talks to backend1 (Django REST Framework + Simple JWT).
/// Change [baseUrl] if the backend runs somewhere other than localhost:8001.
/// - Android emulator: use http://10.0.2.2:8001
/// - iOS simulator / desktop / web: use http://127.0.0.1:8001
class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8001';

  String? _accessToken;
  String? _refreshToken;

  bool get isLoggedIn => _accessToken != null;

  /// POST /api/token/ -> stores access + refresh tokens.
  Future<void> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/token/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (res.statusCode != 200) {
      throw Exception('Login failed (${res.statusCode}): ${res.body}');
    }
    final data = jsonDecode(res.body);
    _accessToken = data['access'];
    _refreshToken = data['refresh'];
  }

  /// POST /api/token/refresh/ -> refreshes the access token using the stored refresh token.
  Future<void> refreshAccessToken() async {
    if (_refreshToken == null) throw Exception('No refresh token available');
    final res = await http.post(
      Uri.parse('$baseUrl/api/token/refresh/'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'refresh': _refreshToken}),
    );
    if (res.statusCode != 200) {
      throw Exception('Token refresh failed (${res.statusCode}): ${res.body}');
    }
    final data = jsonDecode(res.body);
    _accessToken = data['access'];
  }

  /// GET /api/bookings/ -> protected endpoint, requires a valid access token.
  Future<List<dynamic>> fetchBookings() async {
    final res = await http.get(
      Uri.parse('$baseUrl/api/bookings/'),
      headers: {'Authorization': 'Bearer $_accessToken'},
    );
    if (res.statusCode == 401) {
      // Access token expired: try a silent refresh, then retry once.
      await refreshAccessToken();
      return fetchBookings();
    }
    if (res.statusCode != 200) {
      throw Exception('Failed to load bookings (${res.statusCode}): ${res.body}');
    }
    final data = jsonDecode(res.body);
    return data['bookings'] as List<dynamic>;
  }

  void logout() {
    _accessToken = null;
    _refreshToken = null;
  }
}

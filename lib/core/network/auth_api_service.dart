import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthApiService {
  static const String baseUrl = 'https://restaurant-project-kappa.vercel.app';

  // ====== Signup ======
  Future<Map<String, dynamic>> signup(
      String userName,
      String email,
      String password,
      String cPassword,
      String address,
      String phone,
      ) async {
    return _postRequest(
      '$baseUrl/auth/signUp',
      {
        'userName': userName,
        'email': email,
        'password': password,
        'cPassword': cPassword,
        'address': address,
        'phone': phone,
      },
      'Signup failed',
    );
  }

  // ====== Login ======
  Future<Map<String, dynamic>> login(String userData, String password) async {
    return _postRequest(
      '$baseUrl/auth/logIn',
      {
        'userData': userData,
        'password': password,
      },
      'Login failed',
    );
  }

  // ====== Request Helper ======
  Future<Map<String, dynamic>> _postRequest(
      String url,
      Map<String, dynamic> body,
      String errorMsg,
      ) async {
    final response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(body),
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('$errorMsg: ${response.body}');
    }
  }
}

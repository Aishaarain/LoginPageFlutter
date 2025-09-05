import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';

class ApiService {
  final String baseUrl = "https://jsonplaceholder.typicode.com";

  Future<User?> login(String username, String email) async {
    final response = await http.get(Uri.parse("$baseUrl/users"));

    if (response.statusCode == 200) {
      final List users = jsonDecode(response.body);

      // Match username AND email
      final user = users.firstWhere(
        (u) => u["username"] == username && u["email"] == email,
        orElse: () => null,
      );

      if (user != null) {
        return User.fromJson(user);
      }
    }
    return null;
  }
}

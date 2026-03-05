import 'dart:convert';
import 'package:http/http.dart' as http;

abstract class ApiService {
  static const String _baseUrl = "https://retoolapi.dev/rDWgLN/data";

  // 🔹 Récupérer tous les utilisateurs
  static Future<List<Map<String, dynamic>>> fetchAllUsers() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));

      if (response.statusCode == 200) {
        final dynamic data = jsonDecode(response.body);
        return List<Map<String, dynamic>>.from(data);
      } else {
        throw Exception(
          'Erreur GET: ${response.statusCode}, ${response.reasonPhrase}',
        );
      }
    } catch (e, stackTrace) {
      print('Erreur fetchAllUsers: $e');
      print(stackTrace);
      rethrow;
    }
  }

  // 🔹 Supprimer un utilisateur
  static Future<int> deleteUserData(String id) async {
    try {
      final url = Uri.parse("$_baseUrl/$id");

      print("URL DELETE envoyée : $url");

      final response = await http.delete(url);

      // Retool peut retourner 200 ou 204
      if (response.statusCode == 200 ||
          response.statusCode == 204) {
        print("Suppression réussie");
        return 1;
      } else {
        throw Exception(
          'Erreur DELETE: ${response.statusCode}, ${response.reasonPhrase}',
        );
      }
    } catch (e, stackTrace) {
      print('Erreur deleteUserData: $e');
      print(stackTrace);
      rethrow;
    }
  }
}
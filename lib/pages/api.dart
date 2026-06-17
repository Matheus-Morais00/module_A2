import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  static const String baseUrl = "http://localhost:4000/api";

  static Future<List> users() async {
    final response = await http.get(
      Uri.parse("$baseUrl/users"),
    );

    return jsonDecode(response.body);
  }

  static Future<List> escolas() async {
    final response = await http.get(
      Uri.parse("$baseUrl/escolas"),
    );

    return jsonDecode(response.body);
  }

  static Future<List> comentarios() async {
    final response = await http.get(
      Uri.parse("$baseUrl/comentarios"),
    );

    return jsonDecode(response.body);
  }

  static Future<List> imagens() async {
    final response = await http.get(
      Uri.parse("$baseUrl/imagens"),
    );

    return jsonDecode(response.body);
  }

  static Future<List> motds() async {
    final response = await http.get(
      Uri.parse("$baseUrl/motds"),
    );

    return jsonDecode(response.body);
  }
}
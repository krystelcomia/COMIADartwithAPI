import 'dart:convert';
import 'package:http/http.dart' as http;
import 'student.dart';

class ApiService {

  static const String _base = "http://localhost/kitephp/";

  // ── Auth ──────────────────────────────────────────────────

  static Future<Map<String, dynamic>> login(
      String username, String password) async {
    final res = await http.post(
      Uri.parse("${_base}auth.php?action=login"),
      body: {"username": username, "password": password},
    );
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> register(
      String firstname, String lastname,
      String username, String password) async {
    final res = await http.post(
      Uri.parse("${_base}auth.php?action=register"),
      body: {
        "firstname": firstname,
        "lastname":  lastname,
        "username":  username,
        "password":  password,
      },
    );
    return jsonDecode(res.body);
  }

  // ── Students ──────────────────────────────────────────────

  static Future<List<Student>> getStudents() async {
    final res = await http.get(
      Uri.parse("${_base}students.php?action=list"),
    );
    final List data = jsonDecode(res.body);
    return data.map((e) => Student.fromJson(e)).toList();
  }

  static Future<bool> addStudent(Student s) async {
    final res = await http.post(
      Uri.parse("${_base}students.php?action=add"),
      body: s.toJson(),
    );
    return (jsonDecode(res.body)["success"] ?? false) == true;
  }

  static Future<bool> editStudent(Student s) async {
    final res = await http.post(
      Uri.parse("${_base}students.php?action=update"),
      body: s.toJson(),
    );
    return (jsonDecode(res.body)["success"] ?? false) == true;
  }

  static Future<bool> deleteStudent(String id) async {
    final res = await http.post(
      Uri.parse("${_base}students.php?action=remove"),
      body: {"id": id},
    );
    return (jsonDecode(res.body)["success"] ?? false) == true;
  }
}
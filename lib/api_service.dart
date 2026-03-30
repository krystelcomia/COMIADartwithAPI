import 'dart:convert';
import 'package:http/http.dart' as http;
import 'student.dart';

class ApiService {

  static const String baseUrl = "http://localhost/KRYSTELAPI/";

  // LOGIN
  static Future<Map<String, dynamic>> login(String username, String password) async {

    final response = await http.post(
      Uri.parse("${baseUrl}login.php"),
      headers: {
        "Accept": "application/json"
      },
      body: {
        "username": username,
        "password": password
      }
    );

    return jsonDecode(response.body);
  }

  // REGISTER
  static Future<Map<String, dynamic>> register(
      String firstname,
      String lastname,
      String username,
      String password) async {

    final response = await http.post(
      Uri.parse("${baseUrl}register.php"),
      headers: {
        "Accept": "application/json"
      },
      body: {
        "firstname": firstname,
        "lastname": lastname,
        "username": username,
        "password": password
      }
    );

    return jsonDecode(response.body);
  }

  // GET STUDENTS
  static Future<List<Student>> getStudents() async {

    final response = await http.get(
      Uri.parse("${baseUrl}get_students.php")
    );

    List data = jsonDecode(response.body);

    return data.map((e) => Student.fromJson(e)).toList();
  }

  // ADD STUDENT
  static Future<bool> addStudent(Student s) async {

    final response = await http.post(
      Uri.parse("${baseUrl}add_student.php"),
      body: s.toJson()
    );

    final data = jsonDecode(response.body);

    return data["success"] ?? false;
  }

  // EDIT STUDENT
  static Future<bool> editStudent(Student s) async {

    final response = await http.post(
      Uri.parse("${baseUrl}edit_student.php"),
      body: s.toJson()
    );

    final data = jsonDecode(response.body);

    return data["success"] ?? false;
  }

  // DELETE STUDENT
  static Future<bool> deleteStudent(String id) async {

    final response = await http.post(
      Uri.parse("${baseUrl}delete_student.php"),
      body: {
        "id": id
      }
    );

    final data = jsonDecode(response.body);

    return data["success"] ?? false;
  }

}
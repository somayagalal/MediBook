import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/services.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi {
  @override
  Future<List<Doctor>> fetchDoctors() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to load doctors: ${response.statusCode}');
    }
    final list = jsonDecode(response.body) as List;
    return list
        .map((e) => Doctor.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
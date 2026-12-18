import 'dart:convert';

import 'package:http/http.dart' as http;

import '../contract/services.dart';
import '../models/doctor.dart';

class HttpDoctorApi implements DoctorApi {
  final http.Client _client;
  HttpDoctorApi({http.Client? client}) : _client = client ?? http.Client();
  @override
  Future<List<Doctor>> fetchDoctors() async {
    const endpoint = String.fromEnvironment(
      'DOCTORS_URL',
      defaultValue: 'https://jsonplaceholder.typicode.com/users',
    );
    final response = await _client
        .get(Uri.parse(endpoint))
        .timeout(const Duration(seconds: 15));
    if (response.statusCode != 200)
      throw Exception('HTTP ${response.statusCode}');
    final users = jsonDecode(utf8.decode(response.bodyBytes)) as List;
    return users
        .map((u) => Doctor.fromJson(u as Map<String, dynamic>))
        .toList();
  }
}

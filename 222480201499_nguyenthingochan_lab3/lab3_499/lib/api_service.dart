import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio = Dio();
  final String baseUrl = 'https://69e4dae8cfa9394db8da732e.mockapi.io';

  Future<List<dynamic>> getUsers() async {
    try {
      final response = await _dio.get('$baseUrl/login');
      return response.data;
    } catch (e) {
      print('Lỗi gọi API: $e');
      return [];
    }
  }
}
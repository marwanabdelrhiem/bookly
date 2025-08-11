import 'package:dio/dio.dart';

class ApiService {
  final Dio _dio;
  final String _baseUrl = "https://www.googleapis.com/";

  ApiService(Dio dio) : _dio = dio;

  Future<Map<String, dynamic>> get({required String endPoint, Map<String, dynamic>? query,}) async {
    final response = await _dio.get("$_baseUrl$endPoint", queryParameters: query,);

    return response.data;
  }

  Future<Map<String, dynamic>> post({required String endPoint, Map<String, dynamic>? query,}) async {
    final response = await _dio.post("$_baseUrl$endPoint", queryParameters: query,);

    return response.data;
  }
}
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';

class ApiResponse {
  final bool success;
  final String message;
  final Map<String, dynamic>? data;

  ApiResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json) {
    return ApiResponse(
      success: json['success'].toString() == 'true',
      message: json['message'] ?? '',
      data: json,
    );
  }
}

/// Safely parse JSON from a response body that may contain
/// a PHP/server error string prepended before the actual JSON.
Map<String, dynamic> _parseBody(String body) {
  final idx = body.indexOf('{');
  final raw = idx != -1 ? body.substring(idx) : body;
  return jsonDecode(raw) as Map<String, dynamic>;
}

class ApiService {
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  final http.Client _client = http.Client();

  Future<ApiResponse> post(
    String url,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    try {
      final headers = <String, String>{
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }

      final response = await _client
          .post(
            Uri.parse(url),
            headers: headers,
            body: jsonEncode(body),
          )
          .timeout(
            const Duration(milliseconds: ApiConstants.connectTimeout),
          );

      return ApiResponse.fromJson(_parseBody(response.body));
    } on SocketException {
      return ApiResponse(
        success: false,
        message: 'No internet connection. Please try again.',
      );
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Something went wrong: $e',
      );
    }
  }

  Future<ApiResponse> postMultipart(
    String url,
    Map<String, String> fields, {
    String? filePath,
    String fileField = 'registration_proof',
    String? token,
  }) async {
    try {
      final request = http.MultipartRequest('POST', Uri.parse(url));

      request.headers['Accept'] = 'application/json';

      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }

      request.fields.addAll(fields);

      if (filePath != null && filePath.isNotEmpty) {
        final file = await http.MultipartFile.fromPath(fileField, filePath);
        request.files.add(file);
      }

      final streamedResponse = await request.send().timeout(
            const Duration(milliseconds: ApiConstants.connectTimeout),
          );
      final response = await http.Response.fromStream(streamedResponse);

      return ApiResponse.fromJson(_parseBody(response.body));
    } on SocketException {
      return ApiResponse(
        success: false,
        message: 'No internet connection. Please try again.',
      );
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Something went wrong: $e',
      );
    }
  }
}

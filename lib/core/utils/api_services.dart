import 'dart:convert';
import 'dart:developer';

import 'package:hospital_app/core/constants/globalss.dart' as globalss;
import 'package:hospital_app/core/errors/failure.dart';
import 'package:http/http.dart' as http;

abstract class ApiService {
  static final String _baseUrl = globalss.baseurl;

  static Future<dynamic> get(String endpoint,
      {Map<String, String>? headers}) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final response = await http.get(url, headers: headers);

    return _handleResponse(response);
  }

  static Future<dynamic> post(String endpoint,
      {Map<String, String>? headers, dynamic body}) async {
    final url = Uri.parse('$_baseUrl$endpoint');
    final response = await http.post(
      url,
      headers: headers,
      body: body,
    );

    return _handleResponse(response);
  }

  static _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    log(statusCode.toString());
    if (statusCode >= 200 && statusCode < 300) {
      try {
        return jsonDecode(response.body);
      } catch (_) {
        return response.body;
      }
    } else {
      log(ServerFailure.fromResponse(response).toString());
      return ServerFailure.fromResponse(response);
    }
  }
}

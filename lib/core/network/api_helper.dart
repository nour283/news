import 'dart:convert';

import 'package:http/http.dart' as http;

import 'end_points.dart';
import 'error_model.dart';

class ApiHelper {
  static ApiHelper? _instance;
  ApiHelper._();
  static ApiHelper get instance => _instance ??= ApiHelper._();

  Future<Map<String, dynamic>> get({
    required String endpoint,
    Map<String, String>? queryParams,
  }) async {
    final params = {'apiKey': EndPoints.apiKey, ...?queryParams};

    final uri = Uri.parse(
      '${EndPoints.baseUrl}$endpoint',
    ).replace(queryParameters: params);

    final response = await http.get(uri);

    final body = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode == 200) {
      return body;
    } else {
      throw ErrorModel.fromJson(body);
    }
  }
}

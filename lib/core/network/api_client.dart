import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:petshop/core/constants/api_constants.dart';
import 'package:petshop/core/errors/api_exception.dart';
import 'package:petshop/core/session/session_store.dart';

class ApiClient {
  final SessionStore _session;

  ApiClient({required SessionStore session}) : _session = session;

  Uri _uri(String path) => Uri.parse('${ApiConstants.baseUrl}$path');

  Map<String, String> get _headers {
    final token = _session.token;
    return {
      'Content-Type': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }

  Future<dynamic> get(String path) =>
      _send(() => http.get(_uri(path), headers: _headers));

  Future<dynamic> post(String path, Map<String, dynamic> body) => _send(
        () => http.post(_uri(path), headers: _headers, body: jsonEncode(body)),
      );

  Future<dynamic> _send(Future<http.Response> Function() request) async {
    try {
      final http.Response response = await request();
      if (response.statusCode >= HttpStatus.ok &&
          response.statusCode < HttpStatus.multipleChoices) {
        return jsonDecode(response.body);
      }
      throw ApiException(_extractMessage(response));
    } on SocketException {
      throw const ApiException('No internet connection');
    } on http.ClientException {
      throw const ApiException('No internet connection');
    } on FormatException {
      throw const ApiException('Unexpected server response');
    }
  }

  String _extractMessage(http.Response response) {
    return 'Error ${response.statusCode}: ${response.body}';
  }
}

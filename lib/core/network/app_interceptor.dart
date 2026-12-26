import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';

class AppInterceptor extends Interceptor {
  final JsonEncoder _encoder = const JsonEncoder.withIndent('  ');

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log('REQUEST: ${options.method} ${options.uri}');

    log('REQUEST HEADERS:\n${_encoder.convert(options.headers)}');

    if (options.data != null) {
      log('REQUEST BODY:\n${_encoder.convert(options.data)}');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log('RESPONSE STATUS: ${response.statusCode}');
    log('RESPONSE URL: ${response.requestOptions.uri}');

    try {
      final formattedJson = _encoder.convert(response.data);
      log('RESPONSE BODY:\n$formattedJson');
    } catch (e) {
      log('RESPONSE BODY: ${response.data}');
      log('JSON FORMATTING ERROR: $e');
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log('ERROR TYPE: ${err.type}');
    log('ERROR MESSAGE: ${err.message}');

    if (err.response?.data != null) {
      try {
        log('ERROR RESPONSE BODY:\n${_encoder.convert(err.response!.data)}');
      } catch (_) {
        log('ERROR RESPONSE BODY: ${err.response!.data}');
      }
    }

    handler.next(err);
  }
}

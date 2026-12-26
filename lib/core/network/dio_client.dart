import 'package:dio/dio.dart';
import 'package:topicrevision/core/network/app_interceptor.dart';

class DioClient {
  late final Dio dio;
  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://dummyjson.com',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 16),
        headers: {
          "Contenet-Type": "application/json",
          "accept": "application/json",
        },
        responseType: ResponseType.json,
      ),
    );
    dio.interceptors.add(AppInterceptor());
  }
}

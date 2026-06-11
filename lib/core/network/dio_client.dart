import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

class DioClient {
  late final Dio dio;

  DioClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: "https://backend.altamam.cloud",
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = GetStorage().read('access_token');

          if (token != null &&
              token.toString().isNotEmpty) {
            options.headers['Authorization'] =
                'Bearer $token';
          }

          print(
            'REQUEST => ${options.method} ${options.uri}',
          );
          print(
            'HEADER => ${options.headers}',
          );

          handler.next(options);
        },

        onResponse: (response, handler) {
          print(
            'RESPONSE => ${response.data}',
          );

          handler.next(response);
        },

        onError: (error, handler) {
          print(
            'ERROR => ${error.response?.data}',
          );

          handler.next(error);
        },
      ),
    );
  }
}

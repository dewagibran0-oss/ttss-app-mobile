import 'package:dio/dio.dart';

class ApiClient {
  // 1. Masukkan Base URL (Alamat server utama)
  // Contoh: https://api.ttss-maritime.com/v1/
  final String baseUrl = "https://api-placeholder.com/v1";

  late Dio dio;

  ApiClient() {
    dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15), // Maksimal nunggu 15 detik
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // 2. Tambahkan Interceptor (Untuk Log & Cek Error)
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
  }
}

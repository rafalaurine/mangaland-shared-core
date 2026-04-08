import 'package:dio/dio.dart';
import '../config/app_config.dart';

class AppDioClient {
  AppDioClient._internal() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConfig.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }

  static final AppDioClient _instance = AppDioClient._internal();

  factory AppDioClient() => _instance;

  late final Dio _dio;

  Dio get client => _dio;
}

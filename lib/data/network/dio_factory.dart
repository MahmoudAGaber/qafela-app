import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../../app/app_const.dart';
import '../../app/app_prefs.dart';
import '../../app/di.dart';

class DioFactory {
  late Dio _dio;

  DioFactory() {
    _dio = Dio();
    _dio.options = BaseOptions(
      baseUrl: AppConst.baseApiUrl, // Use baseApiUrl for auth endpoints
      connectTimeout: Duration(milliseconds: AppConst.connectionTimeout),
      receiveTimeout: Duration(milliseconds: AppConst.receiveTimeout),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      validateStatus: (status) {
        // Accept all status codes so we can handle errors in the repository
        return status != null && status < 500;
      },
    );
    _addInterceptors();
  }

  void _addInterceptors() {
    _dio.interceptors.addAll([
      _AuthInterceptor(),
      if (true) // Add debug interceptor in debug mode
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
    ]);
  }

  Dio get dio => _dio;
}

class _AuthInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    try {
      final appPrefs = getIt<AppPrefs>();
      final token = appPrefs.getToken();
      
      print('🔍 AuthInterceptor: Request to ${options.path}');
      print('🔍 AuthInterceptor: Token available: ${token != null && token.isNotEmpty}');
      if (token != null && token.isNotEmpty) {
        print('🔍 AuthInterceptor: Adding Bearer token');
        options.headers['Authorization'] = 'Bearer $token';
      } else {
        print('🔍 AuthInterceptor: No token available');
      }
      
      handler.next(options);
    } catch (e) {
      print('🔍 AuthInterceptor: Error getting token: $e');
      handler.next(options);
    }
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      // Handle unauthorized access
      final appPrefs = getIt<AppPrefs>();
      appPrefs.removeToken();
      // Navigate to signin screen or show signin dialog
    }
    
    handler.next(err);
  }
} 
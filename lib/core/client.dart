import 'package:dio/dio.dart';
import 'result.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: "https://api.openweathermap.org/data/2.5",
        validateStatus: (status) => true,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
      ),
    );
  }

  Future<Result<T>> get<T>(
      String path, {
        Map<String, dynamic>? queryParams,
      }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParams);

      if (response.statusCode == 200) {
        return Result.ok(response.data as T);
      } else {
        return Result.error(Exception(response.statusMessage ?? "Unknown Error"));
      }
    } on DioException catch (e) {
      return Result.error(Exception(e.message));
    } catch (e) {
      return Result.error(Exception(e.toString()));
    }
  }
}

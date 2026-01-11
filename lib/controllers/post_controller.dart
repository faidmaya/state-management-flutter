import 'package:dio/dio.dart';
import '../models/post_model.dart';

class PostController {
  PostController({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://jsonplaceholder.typicode.com',
                connectTimeout: const Duration(seconds: 10),
                receiveTimeout: const Duration(seconds: 10),
                headers: {
                  Headers.acceptHeader: Headers.jsonContentType,
                  Headers.contentTypeHeader: Headers.jsonContentType,
                },
              ),
            );

  final Dio _dio;

  Future<List<PostModel>> fetchPosts() async {
    try {
      final response = await _dio.get<List<dynamic>>('/posts');

      final data = response.data;
      if (data == null) {
        throw const FormatException('Response body was empty');
      }

      return data
          .map((json) => PostModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw Exception(error.message);
    } catch (e) {
      throw Exception('Invalid data received');
    }
  }
}

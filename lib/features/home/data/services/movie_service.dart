import 'package:dio/dio.dart';
import 'package:movie_mentorship/core/constant/app_constant.dart';
import 'package:movie_mentorship/features/home/data/models/movi_model.dart';

/// 🧱 Abstract class
abstract class MovieService {
  Future<List<MovieModel>> getPopularMovies({int page = 1});
}

/// 🚀 Implementation
class MovieServiceImpl implements MovieService {
  final Dio _dio = Dio();

  @override
  Future<List<MovieModel>> getPopularMovies({int page = 1}) async {
    try {
      final response = await _dio.get(
        AppConstant.baseUrl(page.toString()),
        options: Options(
          headers: {
            "Authorization": AppConstant.apiAuthorization,
            "accept": "application/json",
          },
        ),
      );

      if (response.statusCode == 200) {
        final List results = response.data['results'];
        return results.map((movie) => MovieModel.fromJson(movie)).toList();
      } else {
        throw Exception(
          'Failed to load movies. Status: ${response.statusCode}',
        );
      }
    } catch (e) {
      throw Exception('Error fetching movies: $e');
    }
  }
}

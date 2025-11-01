import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_mentorship/features/home/data/models/movi_model.dart';
import 'package:movie_mentorship/features/home/data/services/movie_service.dart';

class MovieRepository {
  final MovieService _movieService;
  final String _boxName = "moviesBox";

  MovieRepository(this._movieService);

  Future<List<MovieModel>> getPopularMovies({int page = 1}) async {
    final box = await Hive.openBox(_boxName);

    // 🔹 لو فيه كاش موجود نرجعه على طول
    if (box.containsKey('page_$page')) {
      final cachedData = box.get('page_$page') as List;
      return cachedData.map((e) => MovieModel.fromJson(Map<String, dynamic>.from(e))).toList();
    }

    // 🔹 غير كده نجيب من السيرفر
    final movies = await _movieService.getPopularMovies(page: page);

    // 🔹 نخزنهم في الكاش
    await box.put(
      'page_$page',
      movies.map((m) => m.toJson()).toList(),
    );

    return movies;
  }
}

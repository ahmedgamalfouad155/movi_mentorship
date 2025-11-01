import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_mentorship/features/home/data/models/movi_model.dart';

import 'package:movie_mentorship/features/home/data/services/movie_service.dart';

part 'movie_state.dart';

class MovieCubit extends Cubit<MovieState> {
  final MovieService _movieService;
  int _currentPage = 1;
  bool _isLoadingMore = false;
  List<MovieModel> _movies = [];

  MovieCubit(this._movieService) : super(MovieInitial());

  Future<void> fetchMovies({int page = 1, bool isLoadMore = false}) async {
    try {
      if (isLoadMore) {
        if (_isLoadingMore) return; // 🔹 منع الضغط المتكرر
        _isLoadingMore = true;
      } else {
        emit(MovieLoading());
      }

      final newMovies = await _movieService.getPopularMovies(page: page);

      if (isLoadMore) {
        _movies.addAll(newMovies); // ✅ نضيف بدل ما نستبدل
        _currentPage = page;
        emit(MovieLoaded(List.from(_movies)));
        _isLoadingMore = false;
      } else {
        _movies = newMovies;
        _currentPage = page;
        emit(MovieLoaded(_movies));
      }
    } catch (e) {
      emit(MovieError('Error fetching movies: $e'));
    }
  }

  int get currentPage => _currentPage;
}

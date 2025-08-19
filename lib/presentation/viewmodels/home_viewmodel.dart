import 'package:flutter/foundation.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/usecases/get_trending_movies.dart';
import '../../domain/usecases/get_now_playing_movies.dart';

class HomeViewModel extends ChangeNotifier {
  final GetTrendingMovies getTrendingMovies;
  final GetNowPlayingMovies getNowPlayingMovies;

  List<MovieEntity> trendingMovies = [];
  List<MovieEntity> nowPlayingMovies = [];
  bool isLoading = false;

  HomeViewModel({
    required this.getTrendingMovies,
    required this.getNowPlayingMovies,
  });

  Future<void> fetchMovies(String apiKey) async {
    isLoading = true;
    notifyListeners();

    try {
      trendingMovies = await getTrendingMovies(apiKey);
      nowPlayingMovies = await getNowPlayingMovies(apiKey);
    } catch (e) {
      debugPrint("Error fetching movies: $e");
    }

    isLoading = false;
    notifyListeners();
  }
}

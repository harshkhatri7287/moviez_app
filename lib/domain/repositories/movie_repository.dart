import '../entities/movie_entity.dart';

abstract class MovieRepository {
  Future<List<MovieEntity>> getTrendingMovies(String apiKey);
  Future<List<MovieEntity>> getNowPlayingMovies(String apiKey);
}

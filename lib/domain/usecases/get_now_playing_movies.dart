import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

class GetNowPlayingMovies {
  final MovieRepository repository;

  GetNowPlayingMovies(this.repository);

  Future<List<MovieEntity>> call(String apiKey) {
    return repository.getNowPlayingMovies(apiKey);
  }
}

import '../entities/movie_entity.dart';
import '../repositories/movie_repository.dart';

class GetTrendingMovies {
  final MovieRepository repository;

  GetTrendingMovies(this.repository);

  Future<List<MovieEntity>> call(String apiKey) {
    return repository.getTrendingMovies(apiKey);
  }
}

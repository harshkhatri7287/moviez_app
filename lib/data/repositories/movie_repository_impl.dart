import '../../core/network/movie_api_service.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/local_movie_data_source.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieApiService apiService;
  final LocalMovieDataSource localDataSource = LocalMovieDataSource();

  MovieRepositoryImpl(this.apiService);

  @override
  Future<List<MovieEntity>> getTrendingMovies(String apiKey) async {
    try {
      final response = await apiService.getTrendingMovies(apiKey);
      final movies =
          response.results.map((m) => MovieEntity.fromModel(m)).toList();
      await localDataSource.cacheTrending(movies); 
      return movies;
    } catch (_) {
      return await localDataSource.getTrending();
    }
  }

  @override
  Future<List<MovieEntity>> getNowPlayingMovies(String apiKey) async {
    try {
      final response = await apiService.getNowPlayingMovies(apiKey);
      final movies =
          response.results.map((m) => MovieEntity.fromModel(m)).toList();
      await localDataSource.cacheNowPlaying(movies);
      return movies;
    } catch (_) {
      return await localDataSource.getNowPlaying();
    }
  }
}

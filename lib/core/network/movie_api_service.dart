import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../data/models/movie_response.dart';

part 'movie_api_service.g.dart';

@RestApi(baseUrl: "https://api.themoviedb.org/3")
abstract class MovieApiService {
  factory MovieApiService(Dio dio, {String baseUrl}) = _MovieApiService;

  @GET("/trending/movie/day")
  Future<MovieResponse> getTrendingMovies(@Query("api_key") String apiKey);

  @GET("/movie/now_playing")
  Future<MovieResponse> getNowPlayingMovies(@Query("api_key") String apiKey);
}

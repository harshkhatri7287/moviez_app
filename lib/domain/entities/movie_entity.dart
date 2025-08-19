import '../../data/models/movie_response.dart';

class MovieEntity {
  final int id;
  final String title;
  final String? posterPath;
  final String overview;
  final String? releaseDate;
  final double? voteAverage;
  final int? voteCount;
  final double? popularity;
  final String? backdropPath;

  MovieEntity({
    required this.id,
    required this.title,
    this.posterPath,
    required this.overview,
    this.releaseDate,
    this.voteAverage,
    this.voteCount,
    this.popularity,
    this.backdropPath,
  });

  factory MovieEntity.fromModel(Movie model) {
    return MovieEntity(
      id: model.id,
      title: model.title,
      posterPath: model.posterPath,
      overview: model.overview,
      releaseDate: model.releaseDate,
      voteAverage: model.voteAverage,
      voteCount: model.voteCount,
      popularity: model.popularity,
      backdropPath: model.backdropPath,
    );
  }
}

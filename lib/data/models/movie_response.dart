import 'package:json_annotation/json_annotation.dart';

part 'movie_response.g.dart'; 

@JsonSerializable()
class MovieResponse {
  final int page;
  final List<Movie> results;

  MovieResponse({
    required this.page,
    required this.results,
  });

  factory MovieResponse.fromJson(Map<String, dynamic> json) =>
      _$MovieResponseFromJson(json);

  Map<String, dynamic> toJson() => _$MovieResponseToJson(this);
}

@JsonSerializable()
class Movie {
  final int id;
  final String title;
  @JsonKey(name: "poster_path")
  final String? posterPath;
  final String overview;
  @JsonKey(name: "release_date")
  final String? releaseDate;
  @JsonKey(name: "vote_average")
  final double? voteAverage;
  @JsonKey(name: "vote_count")
  final int? voteCount;
  @JsonKey(name: "popularity")
  final double? popularity;
  @JsonKey(name: "backdrop_path")
  final String? backdropPath;

  Movie({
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

  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);

  Map<String, dynamic> toJson() => _$MovieToJson(this);
}

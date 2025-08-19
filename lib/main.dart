import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';

import 'src/app.dart';
import 'src/settings/settings_controller.dart';
import 'src/settings/settings_service.dart';

import 'core/network/movie_api_service.dart';
import 'data/repositories/movie_repository_impl.dart';
import 'data/repositories/bookmark_repository_impl.dart';
import 'domain/usecases/get_trending_movies.dart';
import 'domain/usecases/get_now_playing_movies.dart';
import 'presentation/viewmodels/home_viewmodel.dart';
import 'presentation/viewmodels/bookmarks_viewmodel.dart';

void main() async {
  final settingsController = SettingsController(SettingsService());
  await settingsController.loadSettings();

  final dio = Dio();
  final apiService = MovieApiService(dio);

  // repositories
  final movieRepository = MovieRepositoryImpl(apiService);
  final bookmarkRepository = BookmarkRepositoryImpl();

  // usecases
  final getTrendingMovies = GetTrendingMovies(movieRepository);
  final getNowPlayingMovies = GetNowPlayingMovies(movieRepository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HomeViewModel(
            getTrendingMovies: getTrendingMovies,
            getNowPlayingMovies: getNowPlayingMovies,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => BookmarksViewModel(bookmarkRepository),
        ),
      ],
      child: MyApp(settingsController: settingsController),
    ),
  );
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/api_constants.dart';
import '../viewmodels/home_viewmodel.dart';
import 'movie_details_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<HomeViewModel>(context, listen: false)
            .fetchMovies(ApiConstants.tmdbApiKey));
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<HomeViewModel>(context);

    return Scaffold(
      body: viewModel.isLoading
          ? Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildMovieSection(
                      "Trending", viewModel.trendingMovies, context),
                  _buildMovieSection(
                      "Now Playing", viewModel.nowPlayingMovies, context),
                ],
              ),
            ),
    );
  }

  Widget _buildMovieSection(
      String title, List movies, BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.all(8.0),
          child: Text(title, style: TextStyle(fontSize: 20)),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MovieDetailsPage(movie: movie),
                    ),
                  );
                },
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      movie.posterPath != null
                          ? Image.network(
                              "${ApiConstants.baseImageUrl}${movie.posterPath}",
                              height: 150,
                            )
                          : Container(
                              height: 150,
                              width: 100,
                              color: Colors.grey,
                            ),
                      SizedBox(height: 5),
                      SizedBox(
                        width: 100,
                        child: Text(
                          movie.title,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

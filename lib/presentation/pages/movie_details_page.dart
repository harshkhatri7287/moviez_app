import 'package:flutter/material.dart';
import 'package:moviez_app/presentation/viewmodels/bookmarks_viewmodel.dart';
import 'package:provider/provider.dart';
import '../../domain/entities/movie_entity.dart';
import '../../core/constants/api_constants.dart';

class MovieDetailsPage extends StatelessWidget {
  final MovieEntity movie;

  const MovieDetailsPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title, overflow: TextOverflow.ellipsis),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✅ Use backdrop image if available
            if (movie.backdropPath != null)
              Center(
                child: Image.network(
                  "${ApiConstants.baseImageUrl}${movie.backdropPath}",
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                final vm =
                    Provider.of<BookmarksViewModel>(context, listen: false);
                vm.toggleBookmark(movie);
                final bookmarked = vm.isBookmarked(movie.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      content: Text(bookmarked
                          ? "Removed from Bookmarks"
                          : "Added to Bookmarks")),
                );
              },
              icon: Icon(Icons.bookmark),
              label: Text("Bookmark"),
            ),

            Text(
              movie.title,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            if (movie.releaseDate != null)
              Text("Release Date: ${movie.releaseDate}"),
            if (movie.voteAverage != null)
              Text("Rating: ${movie.voteAverage} ⭐ (${movie.voteCount} votes)"),
            if (movie.popularity != null)
              Text("Popularity: ${movie.popularity?.toStringAsFixed(1)}"),

            SizedBox(height: 20),
            Text(
              "Overview",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 5),
            Text(movie.overview.isNotEmpty
                ? movie.overview
                : "No description available."),
          ],
        ),
      ),
    );
  }
}

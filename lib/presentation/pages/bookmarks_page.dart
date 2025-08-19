// Pseudo file for Bookmarks Page
// TODO: Build BookmarksPage UI
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/api_constants.dart';
import '../viewmodels/bookmarks_viewmodel.dart';
import 'movie_details_page.dart';

class BookmarksPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<BookmarksViewModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Saved Movies")),
      body: vm.bookmarks.isEmpty
          ? Center(child: Text("No bookmarks yet"))
          : ListView.builder(
              itemCount: vm.bookmarks.length,
              itemBuilder: (context, index) {
                final movie = vm.bookmarks[index];
                return ListTile(
                  leading: movie.posterPath != null
                      ? Image.network("${ApiConstants.baseImageUrl}${movie.posterPath}")
                      : Icon(Icons.movie),
                  title: Text(movie.title),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MovieDetailsPage(movie: movie),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}

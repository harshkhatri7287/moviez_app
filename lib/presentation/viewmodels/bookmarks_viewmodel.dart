// Pseudo file for Bookmarks ViewModel
// TODO: Implement BookmarksViewModel for MVVM
import 'package:flutter/foundation.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/bookmark_repository.dart';

class BookmarksViewModel extends ChangeNotifier {
  final BookmarkRepository repository;

  List<MovieEntity> bookmarks = [];

  BookmarksViewModel(this.repository);

  Future<void> loadBookmarks() async {
    bookmarks = await repository.getBookmarks();
    notifyListeners();
  }

  Future<void> toggleBookmark(MovieEntity movie) async {
    final exists = bookmarks.any((m) => m.id == movie.id);
    if (exists) {
      await repository.removeBookmark(movie.id);
    } else {
      await repository.addBookmark(movie);
    }
    await loadBookmarks();
  }

  bool isBookmarked(int movieId) {
    return bookmarks.any((m) => m.id == movieId);
  }
}

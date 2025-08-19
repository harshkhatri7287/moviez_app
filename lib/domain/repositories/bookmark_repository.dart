import '../entities/movie_entity.dart';

abstract class BookmarkRepository {
  Future<void> addBookmark(MovieEntity movie);
  Future<void> removeBookmark(int id);
  Future<List<MovieEntity>> getBookmarks();
}

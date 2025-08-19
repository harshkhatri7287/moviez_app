import 'package:sqflite/sqflite.dart';
import '../../core/db/database_helper.dart';
import '../../domain/entities/movie_entity.dart';
import '../../domain/repositories/bookmark_repository.dart';

class BookmarkRepositoryImpl implements BookmarkRepository {
  final dbHelper = DatabaseHelper();

  @override
  Future<void> addBookmark(MovieEntity movie) async {
    final db = await dbHelper.database;
    await db.insert('bookmarks', {
      'id': movie.id,
      'title': movie.title,
      'posterPath': movie.posterPath,
      'overview': movie.overview,
      'releaseDate': movie.releaseDate,
      'voteAverage': movie.voteAverage,
      'voteCount': movie.voteCount,
      'popularity': movie.popularity,
      'backdropPath': movie.backdropPath,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  @override
  Future<void> removeBookmark(int id) async {
    final db = await dbHelper.database;
    await db.delete('bookmarks', where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<List<MovieEntity>> getBookmarks() async {
    final db = await dbHelper.database;
    final result = await db.query('bookmarks');
    return result.map((row) => MovieEntity(
      id: row['id'] as int,
      title: row['title'] as String,
      posterPath: row['posterPath'] as String?,
      overview: row['overview'] as String,
      releaseDate: row['releaseDate'] as String?,
      voteAverage: row['voteAverage'] as double?,
      voteCount: row['voteCount'] as int?,
      popularity: row['popularity'] as double?,
      backdropPath: row['backdropPath'] as String?,
    )).toList();
  }
}

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../domain/entities/movie_entity.dart';

class LocalMovieDataSource {
  static final LocalMovieDataSource _instance =
      LocalMovieDataSource._internal();
  factory LocalMovieDataSource() => _instance;
  LocalMovieDataSource._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'movies_cache.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE trending(
            id INTEGER PRIMARY KEY,
            title TEXT,
            posterPath TEXT,
            overview TEXT,
            releaseDate TEXT,
            voteAverage REAL,
            voteCount INTEGER,
            popularity REAL,
            backdropPath TEXT
          )
        ''');
        await db.execute('''
          CREATE TABLE now_playing(
            id INTEGER PRIMARY KEY,
            title TEXT,
            posterPath TEXT,
            overview TEXT,
            releaseDate TEXT,
            voteAverage REAL,
            voteCount INTEGER,
            popularity REAL,
            backdropPath TEXT
          )
        ''');
      },
    );
    return _database!;
  }

  // ✅ Cache Trending
  Future<void> cacheTrending(List<MovieEntity> movies) async {
    final db = await database;
    await db.delete('trending'); // clear old cache
    for (var m in movies) {
      await db.insert('trending', _toMap(m));
    }
  }

  Future<List<MovieEntity>> getTrending() async {
    final db = await database;
    final rows = await db.query('trending');
    return rows.map(_fromMap).toList();
  }

  // ✅ Cache Now Playing
  Future<void> cacheNowPlaying(List<MovieEntity> movies) async {
    final db = await database;
    await db.delete('now_playing'); // clear old cache
    for (var m in movies) {
      await db.insert('now_playing', _toMap(m));
    }
  }

  Future<List<MovieEntity>> getNowPlaying() async {
    final db = await database;
    final rows = await db.query('now_playing');
    return rows.map(_fromMap).toList();
  }

  // Helpers
  Map<String, dynamic> _toMap(MovieEntity movie) => {
        'id': movie.id,
        'title': movie.title,
        'posterPath': movie.posterPath,
        'overview': movie.overview,
        'releaseDate': movie.releaseDate,
        'voteAverage': movie.voteAverage,
        'voteCount': movie.voteCount,
        'popularity': movie.popularity,
        'backdropPath': movie.backdropPath,
      };

  MovieEntity _fromMap(Map<String, dynamic> row) => MovieEntity(
        id: row['id'] as int,
        title: row['title'] as String,
        posterPath: row['posterPath'] as String?,
        overview: row['overview'] as String,
        releaseDate: row['releaseDate'] as String?,
        voteAverage: row['voteAverage'] as double?,
        voteCount: row['voteCount'] as int?,
        popularity: row['popularity'] as double?,
        backdropPath: row['backdropPath'] as String?,
      );
}

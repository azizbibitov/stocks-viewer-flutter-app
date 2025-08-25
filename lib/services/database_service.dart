import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

abstract class IDatabaseService {
  Future<void> initialize();
  Future<void> addToSearchHistory(String query);
  Future<List<String>> getSearchHistory();
  Future<void> clearSearchHistory();
  Future<void> toggleFavorite(String symbol);
  Future<List<String>> getFavoriteSymbols();
  Future<bool> isFavorite(String symbol);
  Future<void> close();
}

class DatabaseService implements IDatabaseService {
  static Database? _database;
  static const String _databaseName = 'stocks_viewer.db';
  static const int _databaseVersion = 1;

  // Table names
  static const String _searchHistoryTable = 'search_history';
  static const String _favoritesTable = 'favorites';

  @override
  Future<void> initialize() async {
    if (_database != null) return;

    final databasePath = await getDatabasesPath();
    final path = join(databasePath, _databaseName);

    _database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create search history table
    await db.execute('''
      CREATE TABLE $_searchHistoryTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        query TEXT NOT NULL,
        timestamp INTEGER NOT NULL
      )
    ''');

    // Create favorites table
    await db.execute('''
      CREATE TABLE $_favoritesTable (
        symbol TEXT PRIMARY KEY,
        timestamp INTEGER NOT NULL
      )
    ''');
  }

  @override
  Future<void> addToSearchHistory(String query) async {
    if (query.isEmpty) return;

    final db = await _getDatabase();
    
    // Remove existing entry if it exists
    await db.delete(
      _searchHistoryTable,
      where: 'query = ?',
      whereArgs: [query],
    );

    // Add new entry at the top
    await db.insert(
      _searchHistoryTable,
      {
        'query': query,
        'timestamp': DateTime.now().millisecondsSinceEpoch,
      },
    );

    // Keep only the last 10 entries
    final allEntries = await db.query(
      _searchHistoryTable,
      orderBy: 'timestamp DESC',
    );

    if (allEntries.length > 10) {
      final entriesToDelete = allEntries.skip(10);
      for (final entry in entriesToDelete) {
        await db.delete(
          _searchHistoryTable,
          where: 'id = ?',
          whereArgs: [entry['id']],
        );
      }
    }
  }

  @override
  Future<List<String>> getSearchHistory() async {
    final db = await _getDatabase();
    final results = await db.query(
      _searchHistoryTable,
      orderBy: 'timestamp DESC',
      limit: 10,
    );

    return results.map((row) => row['query'] as String).toList();
  }

  @override
  Future<void> clearSearchHistory() async {
    final db = await _getDatabase();
    await db.delete(_searchHistoryTable);
  }

  @override
  Future<void> toggleFavorite(String symbol) async {
    final db = await _getDatabase();
    final isCurrentlyFavorite = await isFavorite(symbol);

    if (isCurrentlyFavorite) {
      // Remove from favorites
      await db.delete(
        _favoritesTable,
        where: 'symbol = ?',
        whereArgs: [symbol],
      );
    } else {
      // Add to favorites
      await db.insert(
        _favoritesTable,
        {
          'symbol': symbol,
          'timestamp': DateTime.now().millisecondsSinceEpoch,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  @override
  Future<List<String>> getFavoriteSymbols() async {
    final db = await _getDatabase();
    final results = await db.query(
      _favoritesTable,
      orderBy: 'timestamp DESC',
    );

    return results.map((row) => row['symbol'] as String).toList();
  }

  @override
  Future<bool> isFavorite(String symbol) async {
    final db = await _getDatabase();
    final results = await db.query(
      _favoritesTable,
      where: 'symbol = ?',
      whereArgs: [symbol],
    );

    return results.isNotEmpty;
  }

  @override
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }

  Future<Database> _getDatabase() async {
    if (_database == null) {
      await initialize();
    }
    return _database!;
  }
} 
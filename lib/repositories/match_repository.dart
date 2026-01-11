import 'package:sqflite/sqflite.dart';
import 'package:flutter_application_1/models/matches.dart';

class MatchRepository{
  static Future<Database> _getDatabase() async {
    final database = await openDatabase(
      'catan_score_tracker.db',
      version: 1,
      onCreate: (Database db, version) async {
        await db.execute('''
          CREATE TABLE matches (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            matchName TEXT NOT NULL,
            date TEXT NOT NULL,
            winner TEXT NOT NULL,
            player1Score INTEGER NOT NULL,
            player2Score INTEGER NOT NULL,
            player3Score INTEGER,
            player4Score INTEGER
          )
        ''');
          
      await db.insert('matches', {
        'matchName': 'Test Match',
        'date': '2024-06-01',
        'winner': 'Player 1',
        'player1Score': 10,
        'player2Score': 8,
        'player3Score': 6,
        'player4Score': 4,
      });

      },   
    );

    return database;
  }

  static Future<List<Matches>> getAllMatches() async {
    final db = await _getDatabase();
    final result = await db.query('matches');
    return result.map((json) => Matches.fromMap(json)).toList();
  }

  static Future<int> insertMatch(Matches match) async {
    final db = await _getDatabase();
    return db.insert('matches', match.toMap());
  }

  static Future<int> updateMatch(Matches match) async {
    final db = await _getDatabase();
    return db.update(
      'matches',
      match.toMap(),
      where: 'id = ?',
      whereArgs: [match.id],
    );
  }
  static Future<int> deleteMatch(int id) async {
    final db = await _getDatabase();
    return db.delete(
      'matches',
      where: 'id = ?',
      whereArgs: [id],
    );
  }


    
}
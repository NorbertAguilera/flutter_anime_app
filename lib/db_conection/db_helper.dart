import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:flutter_application_1/Objectes/anime.dart'; // Importa la teva classe Anime

class DatabaseHelper {
  // Singleton Pattern per assegurar que només hi ha una instància de la DB
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database; // La instància de la base de dades

  // Mètode per obtenir la instància de la base de dades
  Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDatabase();
    return _database!;
  }

  // Mètode per inicialitzar (obrir i crear si no existeix) la base de dades
  Future<Database> _initDatabase() async {
    String databasesPath = await getDatabasesPath(); // Ruta on es guarda la DB al dispositiu
    String path = join(databasesPath, 'anime_app.db'); // Nom del fitxer de la DB

    return await openDatabase(
      path,
      version: 1, // Versió de la DB. Incrementar per a migracions (canvis d'esquema)
      onCreate: _onCreate, // Es crida quan la DB es crea per primera vegada
      onUpgrade: _onUpgrade, // Es crida quan la versió de la DB s'incrementa
    );
  }

  // Mètode per crear les taules la primera vegada que s'obre la DB
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE animes(
        id TEXT PRIMARY KEY,
        tittle TEXT,
        poster TEXT,
        banner TEXT,
        type TEXT,
        sinopsis TEXT,
        rating TEXT,
        episodes INTEGER
      )
    ''');
    // Si tinguessis més taules, les crearies aquí també
  }

  // Mètode per actualitzar l'esquema de la DB (en cas de nova versió)
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Si la versió de la DB canvia, pots fer migracions aquí.
    // Per exemple, si vols afegir una nova columna en el futur:
    // if (oldVersion < 2) {
    //   await db.execute("ALTER TABLE animes ADD COLUMN newColumn TEXT;");
    // }
  }

  // --- Operacions CRUD per a la classe Anime ---

  // Inserir un Anime a la DB
  Future<int> insertAnime(Anime anime) async {
    Database db = await database;
    // El mètode 'toMap()' és necessari per convertir l'objecte Anime en un Map
    return await db.insert('animes', anime.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace); // Si ja existeix, el reemplaça
  }

  // Obtenir tots els Animes de la DB
  Future<List<Anime>> getAnimes() async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query('animes');
    return List.generate(maps.length, (i) {
      // El mètode 'fromMap()' és necessari per crear un objecte Anime a partir d'un Map
      return Anime.fromMap(maps[i]);
    });
  }

  // Obtenir un Anime per la seva ID
  Future<Anime?> getAnimeById(String id) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'animes',
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Anime.fromMap(maps.first);
    }
    return null;
  }

  // Actualitzar un Anime existent
  Future<int> updateAnime(Anime anime) async {
    Database db = await database;
    return await db.update(
      'animes',
      anime.toMap(),
      where: 'id = ?',
      whereArgs: [anime.id],
    );
  }

  // Eliminar un Anime per la seva ID
  Future<int> deleteAnime(String id) async {
    Database db = await database;
    return await db.delete(
      'animes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Comprovar si un Anime és favorit (existeix a la DB)
  Future<bool> isAnimeFavorite(String id) async {
    Database db = await database;
    List<Map<String, dynamic>> maps = await db.query(
      'animes',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1, // Només necessitem saber si existeix un registre
    );
    return maps.isNotEmpty;
  }

  // Tancar la base de dades (generalment no necessari en aplicacions mòbils)
  Future<void> close() async {
    Database db = await database;
    db.close();
  }
}
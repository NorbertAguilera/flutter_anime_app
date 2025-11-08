import 'package:flutter_application_1/Objectes/episode.dart';
import 'package:flutter_application_1/WebSrap/buscarAnime.dart';
import 'package:flutter_application_1/db_conection/db_helper.dart';

class Anime {
  final String id;
  final String tittle;
  final String poster;
  final String banner;
  final String type;
  final String sinopsis;
  final String rating;
  int episodes=0;
  final DatabaseHelper databaseHelper = DatabaseHelper();

  Anime({
    required this.id,
    required this.tittle,
    required this.poster,
    required this.banner,
    required this.type,
    required this.sinopsis,
    required this.rating,
  });

  // Mètode per convertir un objecte Anime a un Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tittle': tittle,
      'poster': poster,
      'banner': banner,
      'type': type,
      'sinopsis': sinopsis,
      'rating': rating,
      'episodes' : episodes
    };
  }

  // Constructor per crear un objecte Anime a partir d'un Map (obtingut de la DB)
  factory Anime.fromMap(Map<String, dynamic> map) {
    return Anime(
      id: map['id'] as String,
      tittle: map['tittle'] as String,
      poster: map['poster'] as String,
      banner: map['banner'] as String,
      type: map['type'] as String,
      sinopsis: map['sinopsis'] as String,
      rating: map['rating'] as String,
    );
  }

  Future<List<Episode>> getEpisodes() {
    return BuscarAnimeFLV().getAnimeEpisodes(id);
  }
  void setEpisodes(int episodes) {
    this.episodes = episodes;
  }
  void addFab(){
    databaseHelper.insertAnime(this);
  }
  void deleteAnime(){
     databaseHelper.deleteAnime(id);
  }
  Future<bool> esFab() async {
    // ignore: unnecessary_null_comparison
    return await databaseHelper.isAnimeFavorite(id);
  }
}

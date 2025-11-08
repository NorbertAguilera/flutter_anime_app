import 'dart:developer'; // ✅ Això és suficient per fer servir log()

import 'package:animeflv/animeflv.dart';
import 'package:flutter_application_1/Objectes/anime.dart';
import 'package:flutter_application_1/Objectes/episode.dart';
import 'package:flutter_application_1/Objectes/server.dart';

class BuscarAnimeFLV {
  final AnimeFlv animeflv = AnimeFlv();

  Future<List<Anime>> getAnimes(String anime) async {
    List<Anime> animesList = [];
    try {
      var animes = await animeflv.search(anime);

      for (var item in animes) {
        animesList.add(
          Anime(
            id: item['id'] ?? '',
            tittle: item['title'] ?? '',
            poster: item['poster'] ?? '',
            banner: item['banner'] ?? '',
            type: item['type'] ?? '',
            sinopsis: item['synopsis'] ?? '',
            rating: item['rating'] ?? '',
          ),
        );
      }

    } catch (e, stack) {
      log('Error a getAnimes: $e', name: 'BuscarAnimeFLV', stackTrace: stack);
    }

    return animesList;
  }
  Future<List<Episode>> getAnimeEpisodes(String id) async {
    var animeInfo = await animeflv.getAnimeInfo(id);
    var episodes = animeInfo['episodes'];
    List<Episode> episodesList = [];
    for (var item in episodes) {
      episodesList.add(Episode(
        episode: item['episode'],
        id: item['id'],
        imagePreview: item['imagePreview']        
      ));
    }
    return episodesList;
  }
  Future<List<Server>> getServers(String id) async {

    var episodeInfo = await animeflv.getVideoServers(id);
    List<Server> serverList = [];
    for (var item in episodeInfo) {
      log(item.toString());
      serverList.add(Server(
        server: item['server']??'Null', 
        title: item['title']??'Null', 
        ads: item['ads']??0, 
        url: item['url']??'Null', 
        allow_movile: item['allow_movile']??false, 
        code: item['code']??''
        )
        
      );
    }
    return serverList;
  }
}

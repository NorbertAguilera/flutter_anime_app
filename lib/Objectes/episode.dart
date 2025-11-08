import 'package:flutter_application_1/Objectes/server.dart';
import 'package:flutter_application_1/WebSrap/buscarAnime.dart';

class Episode {
  final int episode;
  final String id;
  final String imagePreview;
  Episode({required this.episode,required this.id,required this.imagePreview});
  Future<List<Server>> getServers(){
    return BuscarAnimeFLV().getServers(id);
  }
}
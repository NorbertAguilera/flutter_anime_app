import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_application_1/Objectes/anime.dart';
import 'package:flutter_application_1/Objectes/episode.dart';
import 'package:flutter_application_1/Pagines/episode_detail_page.dart';
//import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:toggle_switch/toggle_switch.dart';

class AnimeDetailPage extends StatefulWidget {
  final Anime anime;

  const AnimeDetailPage({super.key, required this.anime});

  @override
  State<AnimeDetailPage> createState() => _AnimeDetailPageState();
}

class _AnimeDetailPageState extends State<AnimeDetailPage> {
  List<Episode> episodes = [];
  bool isLoading = true;
  int _currentToggleIndex=0;

  @override
  void initState() {
    super.initState();
    initData();
    loadEpisodes();
  }
  Future<void> initData() async {
  final isFavorite = await esFab();
  final loadedEpisodes = await widget.anime.getEpisodes();

  setState(() {
    _currentToggleIndex = isFavorite ? 0 : 1;
    episodes = loadedEpisodes;
    isLoading = false;
  });
}
  Future<bool> esFab(){
    return widget.anime.esFab();
  }
  Future<void> loadEpisodes() async {
    final loadedEpisodes = await widget.anime.getEpisodes();

    setState(() {
      episodes = loadedEpisodes;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.anime.tittle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.black87,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poster + info
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      widget.anime.poster,
                      width: 150,
                      height: 220,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.broken_image, size: 150),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.anime.tittle,
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            
                            Chip(
                              label: Text(widget.anime.type.toUpperCase()),
                              backgroundColor: Colors.blue[200],
                            ),
                            const SizedBox(width: 8),
                            
                            Chip(
                              label: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.star, color: Colors.orange, size: 16),
                                  const SizedBox(width: 4),
                                  Text(widget.anime.rating.isNotEmpty
                                      ? widget.anime.rating
                                      : "N/A"),
                                ],
                              ),
                              backgroundColor: Colors.yellow[100],
                            ),
                            
                          ],
                        ),
                        SizedBox(width: 9),
                        ToggleSwitch(
                          initialLabelIndex: _currentToggleIndex,
                          customWidths: [90.0, 50.0],
                          cornerRadius: 20.0,
                          activeBgColors: [[Colors.cyan], [Colors.redAccent]],
                          activeFgColor: Colors.white,
                          inactiveBgColor: Colors.grey,
                          inactiveFgColor: Colors.white,
                          totalSwitches: 2,
                          labels: ['FAV', ''],
                          icons: [null, Icons.delete],
                          onToggle: (index) {
                            if (!isLoading) { // Només permetre el canvi si no s'està carregant
                              log('switched to: $index');
                              if (index == 0) { // S'ha seleccionat 'FAV'
                                widget.anime.setEpisodes(episodes.length);
                                widget.anime.addFab();
                                log('Anime afegit a favorits: ${widget.anime.tittle}');
                              } else { // S'ha seleccionat l'icona 'delete'
                                widget.anime.deleteAnime();
                                log('Anime eliminat de favorits: ${widget.anime.tittle}');
                              }
                              // Actualitza l'estat perquè el ToggleSwitch es mantingui amb la selecció
                              setState(() {
                                _currentToggleIndex = index!;
                              });
                            } else {
                              // Si encara està carregant, no fem res i podem avisar l'usuari
                              log('Encara es carrega, no es pot canviar l\'estat de favorit.');
                              // Opcional: mostrar un SnackBar
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Esperant que es carreguin els episodis...'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Sinopsi
              Text(
                'Sinopsi',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                widget.anime.sinopsis.isNotEmpty
                    ? widget.anime.sinopsis
                    : 'No disponible',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 24),

              // Capítols
              Text('Capítols:',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),

              // 🔄 Indicador de càrrega
              if (isLoading)
                Center(child: CircularProgressIndicator())
              else if (episodes.isEmpty)
                Text("No hi ha capítols disponibles.")
              else
                ListView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: episodes.length,
                  itemBuilder: (context, index) {
                    final episode = episodes[index];
                    return ListTile(
                      leading: Icon(Icons.play_circle_outline),
                      title: Text('Capítol ${index + 1}: ${episode.id}'),
                      onTap: () {
                        Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EpisodeDetailPage(episode: episode),
                        ),
                      );
                      },
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

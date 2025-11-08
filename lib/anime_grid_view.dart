import 'package:flutter/material.dart';
import 'package:flutter_application_1/Objectes/anime.dart';
import 'package:flutter_application_1/Pagines/anime_detail_page.dart';
import 'package:flutter_application_1/WebSrap/buscarAnime.dart';
import 'package:flutter_application_1/db_conection/db_helper.dart';

class AnimeGridView extends StatelessWidget {
  final String? animeTittle;
  final GlobalKey<DinamicGridViewState> gridKey;

  const AnimeGridView({
    super.key,
    required this.animeTittle,
    required this.gridKey,
  });

  @override
  Widget build(BuildContext context) {
    return DinamicGridView(
      key: gridKey,
      initialTittle: animeTittle ?? '',
    );
  }
}

/// 🔓 Classe pública perquè pugui ser usada amb GlobalKey
class DinamicGridView extends StatefulWidget {
  final String initialTittle;

  const DinamicGridView({
    super.key,
    required this.initialTittle,
  });

  @override
  DinamicGridViewState createState() => DinamicGridViewState();
}

/// 🔓 Aquesta classe també ha de ser pública
class DinamicGridViewState extends State<DinamicGridView> {
  late List<Anime> _animes = [];
  late BuscarAnimeFLV buscar = BuscarAnimeFLV();

  @override
  void initState() {
    super.initState();
    if(widget.initialTittle != 'Buscar_en_BBDD'){
      _loadAnimes(widget.initialTittle);
    }else{
      _buscarAnimesBBDD();
    }
      
  }
  Future<void> _buscarAnimesBBDD()async {
    DatabaseHelper db_helper = DatabaseHelper();
    final animes = await db_helper.getAnimes();
    setState(() => _animes = animes);
  }
  Future<void> _loadAnimes(String t) async {
    final animes = await buscar.getAnimes(t);
    setState(() => _animes = animes);
  }

  /// ✅ Aquesta és la funció que pots cridar des de fora amb la GlobalKey
  void buscarAnimeExtern(String t) {
    _loadAnimes(t);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(10),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10.0,
              mainAxisSpacing: 10.0,
              childAspectRatio: 1.0,
            ),
            itemCount: _animes.length,
            itemBuilder: (BuildContext context, int index) {
              final anime = _animes[index];
              return Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AnimeDetailPage(anime: anime),
                      ),
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        flex: 3,
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.network(
                            anime.poster,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.image_not_supported),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Flexible(
                                child: Text(
                                  anime.tittle,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Text(
                                'Tipus: ${anime.type}',
                                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                              ),
                              Text(
                                'Rating: ${anime.rating}',
                                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_application_1/anime_grid_view.dart';
class Preferits extends StatelessWidget{
  Preferits({super.key});

  final GlobalKey<DinamicGridViewState> gridKey = GlobalKey<DinamicGridViewState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Expanded(
            child: AnimeGridView(
              gridKey: gridKey,
              animeTittle: 'Buscar_en_BBDD', // senyal per a buscar en bbdd
            ),
          ),
        ),
    );

  }
}
import 'package:flutter/material.dart';
import 'package:flutter_application_1/anime_grid_view.dart';
import 'package:flutter_application_1/header.dart';

class Principal extends StatelessWidget {
  Principal({super.key});

  final GlobalKey<DinamicGridViewState> gridKey = GlobalKey<DinamicGridViewState>();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header amb la funció de cerca que crida el grid
          Header(
            onSearch: (title) {
              if (gridKey.currentState != null) {
                gridKey.currentState!.buscarAnimeExtern(title);
              }
            },

          ),

          // El grid de resultats de l'anime
          Expanded(
            child: AnimeGridView(
              gridKey: gridKey,
              animeTittle: '', // Inicialment buit
            ),
          ),
        ],
      ),
    );
  }
}

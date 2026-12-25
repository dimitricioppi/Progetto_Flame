
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import '../game/primo_gioco_flame.dart';
import 'menu_pausa.dart';
import 'game_over.dart';

class MenuPrincipale extends StatelessWidget {
  const MenuPrincipale({super.key});

  void avviaGioco(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GameWidget(
          game: PrimoGiocoFlame(),

          overlayBuilderMap: {
            'MenuPausa': (BuildContext context, PrimoGiocoFlame game) {
              return MenuPausa(game: game); // Il tuo widget Flutter per la pausa
            },
            'GameOver': (BuildContext context, PrimoGiocoFlame game){
              return GameOver(game: game);
            }
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.amberAccent, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'SURVIVAL GAME',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => avviaGioco(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amberAccent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
                child: const Text('GIOCA', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
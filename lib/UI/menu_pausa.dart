

import 'package:flutter/material.dart';
import '../game/primo_gioco_flame.dart';
import 'menu_principale.dart';

class MenuPausa extends StatelessWidget {
  final PrimoGiocoFlame game;

  const MenuPausa({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Sfondo semi-trasparente per far vedere il gioco congelato dietro
      backgroundColor: Colors.black54,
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
                'PAUSA',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),

              // 1. PULSANTE RESUME
              ElevatedButton(
                onPressed: () {
                  game.overlays.remove('MenuPausa'); // 1. Distrugge l'overlay di pausa
                  game.resumeEngine();               // 2. Fai ripartire il tempo di Flame
                },
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amberAccent, foregroundColor: Colors.black),

                child: const Text('RESUME'),
              ),
              const SizedBox(height: 10),

              // 2. PULSANTE QUIT GAME
              ElevatedButton(
                onPressed: () {

                  game.pauseEngine();
                  game.overlays.remove('MenuPausa');
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const MenuPrincipale()));
                },

                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),

                child: const Text('QUIT GAME'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
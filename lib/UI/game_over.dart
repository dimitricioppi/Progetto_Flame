

import 'package:flutter/material.dart';
import '../game/primo_gioco_flame.dart';
import 'menu_principale.dart';

class GameOver extends StatelessWidget {
  final PrimoGiocoFlame game;

  const GameOver({super.key, required this.game});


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
            border: Border.all(color: Colors.redAccent, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'GAME OVER',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),


              Text(
                'SCORE :\n${game.getPoints()}',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),

              ),

              const SizedBox(height: 20),


              // 2. PULSANTE QUIT GAME
              ElevatedButton(
                onPressed: () {

                  game.pauseEngine();
                  game.overlays.remove('GameOver');
                  Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const MenuPrincipale()));
                },

                style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),

                child: const Text('RETURN TO MENU'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
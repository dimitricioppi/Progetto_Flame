

import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame_basics/game/components/enemies/bersaglio.dart';
import 'package:flutter/material.dart';
import '../../primo_gioco_flame.dart';

class Fuciliere extends Bersaglio {

  double firerate = 1;
  double frameCicle = 0;

  Fuciliere(Vector2 screenSize, Vector2 playerPos, PrimoGiocoFlame game,) :super(
    screenSize,
    playerPos,
    velocity: 40,
    lifetime: 1000,
    health: 20,
    points: 500,
    xp: 50,
  ){
    size = Vector2(50, 50);
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {

    // Un rosso molto più scuro / bordeaux (es. Colors.red[900] o Color(0xFF8B0000))
    final paint = Paint()..color = const Color(0xFF8B0084);
    canvas.drawRect(size.toRect(), paint);
  }

  @override
  void muovi(double dt) {
    Vector2 playerPos = game.quadrato.getPos();
    Vector2 rawDir = playerPos - position;

    frameCicle++;

    if(rawDir.length > 300){

      target = rawDir.normalized();
      position += target * velocity * dt;
    }

    if(rawDir.length < 500 && (frameCicle % (firerate * 60) == 0)){

      game.enemyFire(position);
    }

  }
}
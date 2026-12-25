
import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame_basics/game/components/enemies/bersaglio.dart';
import 'package:flutter/material.dart';
import '../../primo_gioco_flame.dart';

class Inseguitore extends Bersaglio{
  
  
  Inseguitore(Vector2 screenSize, Vector2 playerPos) :super(

    screenSize,
    playerPos,
    velocity: 40,
    lifetime: 1000,
    health: 20,
    points: 200,
    xp: 20,
  ){
    size = Vector2(50, 50);
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {

    // Un rosso molto più scuro / bordeaux (es. Colors.red[900] o Color(0xFF8B0000))
    final paint = Paint()..color = const Color(0xFF8B0000);
    canvas.drawRect(size.toRect(), paint);
  }

  @override
  void muovi(double dt) {
    Vector2 playerPos = game.quadrato.getPos();
    Vector2 rawDir = playerPos - position;

    if (rawDir.length2 > 0) {
      target = rawDir.normalized();
      position += target * velocity * dt;
    }
  }

}
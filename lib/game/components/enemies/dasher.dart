import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flame_basics/game/components/enemies/bersaglio.dart';
import 'package:flutter/material.dart';
import '../../primo_gioco_flame.dart';

class Dasher extends Bersaglio{

  double cooldown = 3.5;
  double frameCicle = 1;
  int dashDuration = 30;
  int dash = 0;
  bool dashing = false;

  Dasher(Vector2 screenSize, Vector2 playerPos) :super(

    screenSize,
    playerPos,
    velocity: 30,
    lifetime: 1000,
    health: 24,
    points: 40,
    xp: 40,
  ){
    size = Vector2(35, 35);
    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {

    // Un rosso molto più scuro / bordeaux (es. Colors.red[900] o Color(0xFF8B0000))
    final paint = Paint()..color = Colors.green;
    canvas.drawRect(size.toRect(), paint);
  }

  @override
  void muovi(double dt) {
    Vector2 playerPos = game.quadrato.getPos();
    Vector2 rawDir = playerPos - position;

    frameCicle++;

    if(rawDir.length > 0 && (frameCicle % (cooldown * 60) == 0) && dashing == false){

      target = rawDir.normalized();
      dashing = true;

    } else if (rawDir.length > 0 && dashing == false){

      target = rawDir.normalized();
      position += target * velocity * dt;

    } else if (rawDir.length > 0 && dashing == true && dash < dashDuration){

      position += target * velocity * dt * 10;
      dash++;

    } else if (dashing == true && dash >= dashDuration){

      dash = 0;
      dashing = false;
      frameCicle -= dashDuration;
    }


    /*
    if (rawDir.length2 > 0) {
      target = rawDir.normalized();
      position += target * velocity * dt;
    }

     */
  }
}
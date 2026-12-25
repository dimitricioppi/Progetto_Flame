

import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import '../../primo_gioco_flame.dart';


class Bersaglio extends PositionComponent with HasGameReference<PrimoGiocoFlame> {
  double velocity;
  Vector2 target = Vector2(1, 0);
  double lifetime;
  int health;
  int points;
  int xp;


  //  Parametri configurabili con i tuoi valori di default
  Bersaglio(
      Vector2 screenSize, Vector2 playerPos, {
        this.velocity = 150.0,
        this.lifetime = 7.0,
        this.health = 10,
        this.points = 100,
        this.xp = 10,
      }) {
    size = Vector2(30, 30);
    anchor = Anchor.center;


    Random rand = Random();

    if(rand.nextBool() == true){

      if(rand.nextBool() == true){
        position = Vector2(
            rand.nextDouble() * ((screenSize.x + 200) - screenSize.x) + screenSize.x + playerPos.x - screenSize.x/2,
            rand.nextDouble() * screenSize.y + playerPos.y - screenSize.y/2
        );
      } else {
        position = Vector2(
            rand.nextDouble() * -200 + playerPos.x - screenSize.x/2,
            rand.nextDouble() * screenSize.y + playerPos.y - screenSize.y/2
        );
      }
    } else{

      if(rand.nextBool() == true){
        position = Vector2(
            rand.nextDouble() * screenSize.x + playerPos.x - screenSize.x/2,
            rand.nextDouble() * ((screenSize.y + 200) - screenSize.y) + screenSize.y + playerPos.y - screenSize.y/2
        );
      } else {
        position = Vector2(
            rand.nextDouble() * screenSize.x + playerPos.x - screenSize.x/2,
            rand.nextDouble() * -200 + playerPos.y - screenSize.y/2
        );
      }
    }



    Vector2 randVec = Vector2(
      rand.nextDouble() * ((screenSize.x - 30) - 30) + 30 + playerPos.x,
      rand.nextDouble() * ((screenSize.y - 30) - 30) + 30 + playerPos.y,
    );

    Vector2 rawDir = randVec - position;

    if (rawDir.length2 > 0) {
      target = rawDir.normalized();
    } else {
      target = Vector2(1, 0);
    }

    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.redAccent;
    canvas.drawRect(size.toRect(), paint);
  }

  @override
  void update(double dt) {
    super.update(dt);

    //  Chiamiamo il movimento sovrascrivibile
    muovi(dt);

    lifetime -= dt;
    if (lifetime <= 0) {
      removeFromParent();
    } else if (health <= 0) {
      destroy();
    }
  }

  //  Il movimento base in linea retta
  void muovi(double dt) {
    position += target * velocity * dt;
  }

  void depleteHealth(int damage) {
    health = health - damage;
  }

  void destroy() {
    game.addPoints(points);
    game.giveXp(xp);
    removeFromParent();
  }
}
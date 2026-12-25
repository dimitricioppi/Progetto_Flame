import 'package:flame/components.dart';
import 'package:flame_basics/game/primo_gioco_flame.dart';
import 'package:flutter/material.dart';
import 'package:flame/collisions.dart';

import '../enemies/bersaglio.dart';
import '../weapons/proiettile_nemico.dart';

class QuadratoMobile extends PositionComponent with CollisionCallbacks {
  double velocita = 100;
  int lives = 5;
  int contactDamage = 1000;
  int level = 0;
  int xp = 0;
  //int xp = 100;
  int xpLevelUp = 100;
  late Vector2 direction;

  final PrimoGiocoFlame game;

  QuadratoMobile(this.game) {
    position = Vector2(game.size.x /2, game.size.y /2);
    size = Vector2(40, 40);
    direction = Vector2(0,0);
    anchor = Anchor.center;

    add(RectangleHitbox());
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.blueAccent;
    canvas.drawRect(size.toRect(), paint);
  }

  @override
  void update(double dt) {
    super.update(dt);

    direction = game.movemetJoystick.relativeDelta;

    position += direction * velocita * dt;

    if(lives <= 0){

      removeFromParent();
      game.renderGameOver();
    }
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);

    if (other is Bersaglio) {
      other.depleteHealth(contactDamage);
      lives -= 1;
    } else if (other is ProiettileNemico) {
      lives -= other.getDamage();
    }
  }

  void gainXp(int xpGain){
    xp += xpGain;
    if (xp >= xpLevelUp){

      level++;
      xp -= xpLevelUp;
      xpLevelUp * 1.1;
    }


  }

  int getLevel() => level;
  Vector2 getPos() => position;
}
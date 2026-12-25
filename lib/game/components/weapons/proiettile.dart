

import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

import '../enemies/bersaglio.dart';

import '../../primo_gioco_flame.dart';

class Proiettile extends PositionComponent with CollisionCallbacks, HasGameReference<PrimoGiocoFlame> {
  double velocity = 1000;
  late Vector2 target;
  double lifetime = 3.0;
  int damage = 40;
  RectangleHitbox hitbox = RectangleHitbox();
  double explosionRange = 15.0;
  int penetration = 0;


  Proiettile(Vector2 initPos, Vector2 targetPos, int scaling) {
    position = initPos;
    target = (targetPos - initPos).normalized();
    size = Vector2(7, 7);
    anchor = Anchor.center;

    damage += scaling;

    angle = target.angleToSigned(Vector2(1, 0)) ;

    add(hitbox);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.amberAccent;
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), 7, paint);
  }

  @override
  void update(double dt) {
    super.update(dt);


    double steps = 10;
    Vector2 totDisplacemet = target * velocity * dt;
    Vector2 stepDisplacement = totDisplacemet / steps;


    double hitboxDist = velocity * dt;

    hitbox.size = Vector2(size.x + 3 + hitboxDist, size.y);

    for (int i = 0; i < steps; i++){

      position += stepDisplacement;
    }


    lifetime -= dt;
    if (lifetime <= 0) {
      removeFromParent();
    }
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);


    if (other is Bersaglio) {
      game.weponExplosion(position, size * explosionRange, damage);

      if (penetration > 0){
        penetration--;
      } else{
        removeFromParent();
      }
    }
  }

}


import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

import '../player/quadrato_mobile.dart';
import '../weapons/proiettile.dart';

class ProiettileNemico extends PositionComponent with CollisionCallbacks  {

  double velocity = 150;
  late Vector2 target;
  double lifetime = 10.0;
  int damage = 1;
  bool hasHit = false;
  RectangleHitbox hitbox = RectangleHitbox();


  ProiettileNemico(Vector2 initPos, Vector2 targetPos){
    position = initPos;
    target = (targetPos - initPos).normalized();
    size = Vector2(10, 10);
    anchor = Anchor.center;

    angle = target.angleToSigned(Vector2(1, 0)) ;

    add(hitbox);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.purple;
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

    if (hasHit == true) return;

    if (other is QuadratoMobile) {
      hasHit = true;
      removeFromParent();
    }
  }

  int getDamage() => damage;



}
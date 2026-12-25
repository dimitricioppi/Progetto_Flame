import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';

import '../enemies/bersaglio.dart';

class Esplosione extends PositionComponent with CollisionCallbacks {
  double velocity = 0;
  double lifetime = 0.5;
  CircleHitbox hitbox = CircleHitbox();
  int damage = 0;



  Esplosione(Vector2 initPos, Vector2 s, int dmg ) {
    position = initPos;
    anchor = Anchor.center;
    add(hitbox);
    damage = dmg;
    size = s;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.pinkAccent.withValues(alpha: 0.3);
    canvas.drawCircle(Offset(size.x / 2, size.y / 2), size.x, paint);
  }

  @override
  void update(double dt) {
    super.update(dt);

    hitbox.radius = size.x;

    lifetime -= dt;
    if (lifetime <= 0) {
      removeFromParent();
    }
  }

  @override
  void onCollision(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollision(intersectionPoints, other);

    if (other is Bersaglio) {
      other.depleteHealth(damage);
    }
  }

}
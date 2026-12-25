

import 'package:flame/components.dart';
import 'package:flame_basics/game/primo_gioco_flame.dart';
import 'package:flutter/material.dart';
import 'dart:math' as math;




class Puntatore extends PositionComponent {


  double velocita = 500;
  late Vector2 direction;

  final PrimoGiocoFlame game;

  Puntatore(this.game) {
    position = game.quadrato.getPos();
    size = Vector2(-75, 2);
    direction = Vector2(1,0);
    anchor = Anchor.centerRight;

  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final paint = Paint()..color = Colors.white.withValues(alpha: 0.5);
    canvas.drawRect(size.toRect(), paint);

  }

  @override
  void update(double dt) {
    super.update(dt);


    if (!game.targetJoistic.relativeDelta.isZero()) {

      direction = game.targetJoistic.relativeDelta;
    }



    angle = math.atan2(direction.y, direction.x);
    position = game.quadrato.getPos();


  }

  Vector2 getPos(){
    return position + direction;
  }
}

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class Punteggio extends TextComponent {

  int points = 0;
  int level = 0;

  Punteggio(){

    text = 'LV: $level       POINTS: $points';
    size = Vector2(40, 40);
    anchor = Anchor.topLeft;

  }

  void updatePoints (int update){

    points +=update;
    text = 'LV: $level       POINTS: $points';
  }

  void updateLevel(int lv) {
    level = lv;
    text = 'LV: $level       POINTS: $points';
  }

  void resetPoints() => points = 0;
  void resetLevel() => level = 0;
  int getPoints() => points;
}
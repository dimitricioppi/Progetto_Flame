

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class BottoneFuoco extends PositionComponent with TapCallbacks {
  final VoidCallback fuocoOnOff;

  BottoneFuoco({required this.fuocoOnOff})
      : super(
    size: Vector2(60, 60),
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      TextComponent(
        text: '*',
        position: size / 2,
        anchor: Anchor.center,
      ),
    );
  }

  @override
  void onTapDown(TapDownEvent event) {
    event.handled = true; // Impedisce di sparare quando si fa tap sul tasto
    fuocoOnOff();
  }
}
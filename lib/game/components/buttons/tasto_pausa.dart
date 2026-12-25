import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class TastoPausa extends PositionComponent with TapCallbacks {
  final VoidCallback onTapPausa;

  TastoPausa({required this.onTapPausa})
      : super(
    size: Vector2(40, 40),
  );

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    add(
      TextComponent(
        text: '||',
        position: size / 2,
        anchor: Anchor.center,
      ),
    );
  }

  @override
  void onTapDown(TapDownEvent event) {
    event.handled = true; // Impedisce di sparare quando si fa tap sul tasto
    onTapPausa();
  }
}
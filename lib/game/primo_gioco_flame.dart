

// lib/game/primo_gioco_flame.darimport 'dart:ui';

import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/events.dart';
import 'package:flame/input.dart';
import 'package:flame_basics/game/components/enemies/dasher.dart';
import 'package:flame_basics/game/components/enemies/fuciliere.dart';
import 'package:flame_basics/game/components/weapons/proiettile_nemico.dart';
import 'package:flutter/material.dart';

// Import dei vari componenti dalle loro sotto-cartelle
import 'components/player/quadrato_mobile.dart';
import 'components/enemies/bersaglio.dart';
import 'components/weapons/proiettile.dart';
import 'components/weapons/esplosione.dart';
import 'components/buttons/tasto_pausa.dart';
import 'components/game_hud/punteggio.dart';
import 'components/enemies/inseguitore.dart';
import 'components/buttons/bottone_fuoco.dart';
import 'components/player/puntatore.dart';

class PrimoGiocoFlame extends FlameGame with TapCallbacks, HasCollisionDetection {
  late QuadratoMobile quadrato;
  late Puntatore puntatore;
  late Punteggio punteggio;
  late Timer spawnerTimer;
  late Timer spawnerInseguitore;
  late Timer spawnerFuciliere;
  late Timer spawnerDasher;
  late Timer bulletTimer;
  late JoystickComponent movemetJoystick;
  late JoystickComponent targetJoistic;
  late bool fuoco;
  late double frameCicle;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    fuoco = false;
    quadrato = QuadratoMobile(this);
    punteggio = Punteggio();
    world.add(quadrato);
    camera.follow(quadrato);

    puntatore = Puntatore(this);
    world.add(puntatore);

    movemetJoystick = JoystickComponent(
      // Il cerchio interno (quello che muovi)
      knob: CircleComponent(radius: 20, paint: Paint()..color = Colors.blue),
      // Il cerchio esterno (lo sfondo)
      background: CircleComponent(radius: 50, paint: Paint()..color = Colors.blue.withValues(alpha: 0.5)),
      // Posizionamento fisso: margine in basso a SINISTRA
      margin: const EdgeInsets.only(left: 30, bottom: 30),
    );

    add(movemetJoystick);
    camera.viewport.add(movemetJoystick);

    targetJoistic = JoystickComponent(
      // Il cerchio interno (quello che muovi)
      knob: CircleComponent(radius: 20, paint: Paint()..color = Colors.blue),
      // Il cerchio esterno (lo sfondo)
      background: CircleComponent(radius: 50, paint: Paint()..color = Colors.blue.withValues(alpha: 0.5)),
      // Posizionamento fisso: margine in basso a DESTRA
      margin: const EdgeInsets.only(right: 30, bottom: 30),
    );

    add(targetJoistic);
    camera.viewport.add(targetJoistic);


    spawnerTimer = Timer(
      0.3,
      repeat: true,
      onTick: () => world.add(Bersaglio(size, quadrato.getPos())),
    );

    spawnerInseguitore = Timer(
      5,
      repeat: true,
      onTick: () => world.add(Inseguitore(size, quadrato.getPos())),
    );
    spawnerFuciliere = Timer(

      10,
      repeat:  true,
      onTick: () => world.add(Fuciliere(size, quadrato.getPos(), this))
    );

    spawnerDasher = Timer(

      //7,
      3,
      repeat: true,
      onTick: () => world.add(Dasher(size, quadrato.getPos()))
    );

    bulletTimer = Timer(

      0.2,
      repeat: true,
      onTick: () => world.add(Proiettile(quadrato.getPos(), puntatore.getPos(), getPlayerLevel()))


    );

    add(TastoPausa(onTapPausa: apriPausa)
      ..priority = 100
      ..position = Vector2(size.x - 60, 20)
    );

    add(BottoneFuoco(fuocoOnOff: fuocoOnOff)

        ..priority = 100
        ..position = Vector2(size.x - 110, size.y - 180)
    );

    add(punteggio
    ..priority = 100
    ..position = Vector2(size.x / 2, 20));
  }

  /// Metodo che viene richiamato al click sul tasto di pausa
  void apriPausa() {
    pauseEngine();             // Congela il gioco
    overlays.add('MenuPausa'); // Apre il menù di pausa Flutter
  }

  void fuocoOnOff(){

    if(fuoco == false){
      fuoco = true;
    } else if(fuoco == true){
      fuoco = false;
    }
  }

  @override
  void update(double dt) {

    final clampDt = dt.clamp(0.00, 0.035);

    super.update(clampDt);
    spawnerTimer.update(clampDt);
    //spawnerInseguitore.update(clampDt);
    //spawnerFuciliere.update(clampDt);
    //spawnerDasher.update(clampDt);

    if(fuoco == true){

      bulletTimer.update(clampDt);
    }

  }

  void enemyFire(Vector2 pos) => world.add(ProiettileNemico(pos, quadrato.getPos()));

  void weponExplosion(Vector2 pos, Vector2 size, int damage) => world.add(Esplosione(pos, size, damage));

  void addPoints(int points) {
    punteggio.updatePoints(points);
    punteggio.updateLevel(quadrato.getLevel());

  }

  void renderGameOver(){

    pauseEngine();
    overlays.add('GameOver');
  }

  int getPoints() => punteggio.getPoints();
  int getPlayerLevel() => quadrato.getLevel();
  void giveXp(int xp) => quadrato.gainXp(xp);

}
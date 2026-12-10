import 'dart:async';
import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/extensions.dart';
import 'package:flame/game.dart';
import 'package:flame_forge2d/flame_forge2d.dart';
import 'package:sensors_plus/sensors_plus.dart';

import '../actors/bodies/BallB.dart';
import '../objects/Wall.dart';

class FootballGame extends Forge2DGame {
  StreamSubscription<AccelerometerEvent>? _subAcelerometro;
  List<Wall> _paredes = [];
  bool _blCargado = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    camera.viewport.add(FpsTextComponent());
    world.add(BallB(bType: BodyType.dynamic,restitution: 1));
    //world.add(Ball(initialPosition:Vector2(3, 0),bType: BodyType.dynamic,restitution: 0));
    world.add(BallB(initialPosition:Vector2(0, -3),bType: BodyType.dynamic,restitution: 1));
    _reconstruirParedes();
    _blCargado = true;

    _subAcelerometro = accelerometerEventStream(
      samplingPeriod: SensorInterval.gameInterval,
    ).listen((e) {
      // Ejes del sensor (fijos al móvil en vertical) -> ejes de pantalla en landscapeLeft
      world.gravity = Vector2(e.y, e.x) * 2;
    });


    /*final ball = await loadSprite('assets/images/football.png');
    world.add(
      SpriteComponent(
        sprite: ball,
        position: Vector2.zero(),
        size: Vector2.all(180),
        anchor: Anchor.center,
      ),
    );*/

    //
  }

  /// La pantalla cambia de tamaño despues de arrancar (giro a horizontal,
  /// pantalla completa), asi que las paredes se recalculan en cada cambio.
  @override
  void onGameResize(Vector2 size) {
    super.onGameResize(size);
    if (_blCargado) {
      _reconstruirParedes();
    }
  }

  void _reconstruirParedes() {
    final r = camera.visibleWorldRect;
    final topLeft = r.topLeft.toVector2();
    final topRight = r.topRight.toVector2();
    final bottomRight = r.bottomRight.toVector2();
    final bottomLeft = r.bottomLeft.toVector2();

    if (_paredes.isEmpty) {
      // Las paredes se crean UNA sola vez; despues solo se mueven.
      _paredes = [
        Wall(topLeft, topRight, "techo"),
        Wall(topRight, bottomRight, "derecha"),
        Wall(bottomLeft, bottomRight, "suelo"),
        Wall(topLeft, bottomLeft, "izquierda"),
      ];
      world.addAll(_paredes);
    } else {
      _paredes[0].mover(topLeft, topRight);
      _paredes[1].mover(topRight, bottomRight);
      _paredes[2].mover(bottomLeft, bottomRight);
      _paredes[3].mover(topLeft, bottomLeft);
    }

    // Si la pantalla se ha encogido, los balones que quedaron fuera vuelven
    // al centro para que no se escapen.
    final dentro = r.deflate(0.5);
    for (final ball in world.children.whereType<BallB>()) {
      if (ball.isLoaded && !dentro.contains(ball.body.position.toOffset())) {
        ball.body.setTransform(dentro.center.toVector2(), ball.body.rotation);
      }
    }
  }

  @override
  void onRemove() {
    _subAcelerometro?.cancel();
    super.onRemove();
  }
}

import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/extensions.dart';
import 'package:flame/game.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

import '../actors/bodies/BallB.dart';
import '../objects/Wall.dart';

class FootballGame extends Forge2DGame {

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    camera.viewport.add(FpsTextComponent());
    world.add(BallB(bType: BodyType.dynamic,restitution: 1));
    //world.add(Ball(initialPosition:Vector2(3, 0),bType: BodyType.dynamic,restitution: 0));
    world.add(BallB(initialPosition:Vector2(0, -3),bType: BodyType.dynamic,restitution: 1));
    world.addAll(createBoundaries());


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

  List<Component> createBoundaries() {
    final visibleRect = camera.visibleWorldRect;
    final topLeft = visibleRect.topLeft.toVector2();
    final topRight = visibleRect.topRight.toVector2();
    final bottomRight = visibleRect.bottomRight.toVector2();
    final bottomLeft = visibleRect.bottomLeft.toVector2();

    return [
      Wall(topLeft, topRight,"techo"),
      Wall(topRight, bottomRight,"derecha"),
      Wall(bottomLeft, bottomRight,"suelo"),
      Wall(topLeft, bottomLeft,"izquierda"),
    ];
  }
}

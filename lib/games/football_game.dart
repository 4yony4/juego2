import 'dart:ui';

import 'package:flame/components.dart';
import 'package:flame/game.dart';

class FootballGame extends FlameGame {
  @override
  Color backgroundColor() => const Color(0xFFFFFFFF);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    camera.viewfinder.anchor = Anchor.center;

    final ball = await loadSprite('assets/images/football.png');
    world.add(
      SpriteComponent(
        sprite: ball,
        position: Vector2.zero(),
        size: Vector2.all(180),
        anchor: Anchor.center,
      ),
    );
  }
}

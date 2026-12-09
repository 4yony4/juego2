import 'package:flame/game.dart';
import 'package:flutter/material.dart';

import 'games/football_game.dart';

void main() {
  runApp(
    GameWidget<FootballGame>.managed(gameFactory: FootballGame.new),
  );
}

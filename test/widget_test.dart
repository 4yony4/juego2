import 'package:flame/game.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:juego2/games/football_game.dart';

void main() {
  testWidgets('runs as a Flame game', (tester) async {
    final game = FootballGame();
    await tester.pumpWidget(GameWidget(game: game));
    expect(game, isA<FlameGame>());
    expect(find.byType(GameWidget<FootballGame>), findsOneWidget);
  });
}

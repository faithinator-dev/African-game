import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/game_engine.dart';

void main() {
  group('GameState', () {
    test('starts with a fictional world and player resources', () {
      final game = GameState.newGame();
      expect(game.day, 1);
      expect(game.food, greaterThan(0));
      expect(game.actors.length, 5);
    });
    test('player action changes state and advances time', () {
      final game = GameState.newGame();
      final initialTrust = game.actor('merchant').trust;
      game.act('commerce');
      expect(game.day, 2);
      expect(game.actor('merchant').trust, greaterThan(initialTrust));
      expect(game.chronicle, isNotEmpty);
    });
    test('market investment respects available wealth', () {
      final game = GameState.newGame();
      final initialFood = game.food;
      game.act('market');
      expect(game.food, initialFood + 12);
      expect(game.wealth, 34);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/data/world_name_registry.dart';

void main() {
  test('NPC name registry provides multiple culturally grouped name pools', () {
    expect(WorldNameRegistry.namesFor('Yoruba'), contains('Aderonke'));
    expect(WorldNameRegistry.namesFor('Arabic'), contains('Yusuf'));
    expect(WorldNameRegistry.namesFor('Japanese'), contains('Akira'));
    expect(WorldNameRegistry.familyNamesFor('Akan'), contains('Mensah'));
    expect(WorldNameRegistry.namesFor('unknown'), isNotEmpty);
  });
}

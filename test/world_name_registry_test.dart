import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/data/world_name_registry.dart';

void main() {
  test('every mapped polity has 100 distinct procedural names', () {
    for (final polity in WorldNameRegistry.polityCultures.keys) {
      final names=WorldNameRegistry.namesForPolity(polity);
      expect(names,hasLength(100),reason:polity);
      expect(names.toSet(),hasLength(100),reason:polity);
    }
  });
  test('polity name generation is deterministic and culture-specific', () {
    expect(WorldNameRegistry.fullNameForPolity('benin',0),isNot(WorldNameRegistry.fullNameForPolity('oyo',0)));
    expect(WorldNameRegistry.fullNameForPolity('oyo',12),WorldNameRegistry.fullNameForPolity('oyo',12));
  });
  test('NPC name registry provides multiple culturally grouped name pools', () {
    expect(WorldNameRegistry.namesFor('Yoruba'), contains('Aderonke'));
    expect(WorldNameRegistry.namesFor('Arabic'), contains('Yusuf'));
    expect(WorldNameRegistry.namesFor('Japanese'), contains('Akira'));
    expect(WorldNameRegistry.familyNamesFor('Akan'), contains('Mensah'));
    expect(WorldNameRegistry.namesFor('unknown'), isNotEmpty);
  });
}

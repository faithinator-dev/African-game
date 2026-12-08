import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/data/world_name_registry.dart';
import 'package:african_empires/game/phase_five_simulation.dart';

void main() {
  test('every mapped polity has 100 distinct procedural names', () {
    for (final polity in WorldNameRegistry.polityCultures.keys) {
      final names=WorldNameRegistry.namesForPolity(polity);
      expect(names,hasLength(100),reason:polity);
      expect(names.toSet(),hasLength(100),reason:polity);
    }
  });
  test('every selectable 1500 polity has a dedicated cultural name mapping', () {
    for (final state in historicalStates1500) {
      expect(WorldNameRegistry.polityCultures.containsKey(state.id.replaceAll('-', '_')),isTrue,reason:state.id);
      expect(WorldNameRegistry.namesForPolity(state.id).toSet(),hasLength(100),reason:state.id);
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

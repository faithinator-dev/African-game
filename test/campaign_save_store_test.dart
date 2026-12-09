import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:african_empires/game/campaign_save_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('writes manual slot and matching autosave with a versioned envelope', () async {
    final payload = <String, dynamic>{'day': 145, 'playerName': 'Akin'};
    await CampaignSaveStore.save(payload, slot: 2);

    final slot = await CampaignSaveStore.load(slot: 2);
    final autosave = await CampaignSaveStore.loadAutosave();
    expect(slot?['day'], 145);
    expect(slot?['playerName'], 'Akin');
    expect(slot?['savedAt'], isA<String>());
    expect(autosave?['day'], 145);
    expect((await CampaignSaveStore.listSlots())[1]?['day'], 145);
  });

  test('deletes only the selected manual slot', () async {
    await CampaignSaveStore.save({'day': 10}, slot: 1);
    await CampaignSaveStore.save({'day': 20}, slot: 2);
    await CampaignSaveStore.deleteSlot(1);

    expect(await CampaignSaveStore.load(slot: 1), isNull);
    expect((await CampaignSaveStore.load(slot: 2))?['day'], 20);
    expect((await CampaignSaveStore.loadAutosave())?['day'], 20);
  });

  test('rejects malformed and unsupported-version save records safely', () async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('african_empires_campaign_slot_1', '{broken');
    await prefs.setString('african_empires_campaign_slot_2',
        '{"version":99,"payload":{"day":1}}');

    expect(await CampaignSaveStore.load(slot: 1), isNull);
    expect(await CampaignSaveStore.load(slot: 2), isNull);
  });
}

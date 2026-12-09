import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Local, versioned campaign storage. Each slot is independent; writes are
/// atomic at the preference-value level and invalid records are never loaded.
class CampaignSaveStore {
  CampaignSaveStore._();
  static const int currentVersion = 1;
  static const String _prefix = 'african_empires_campaign_slot_';
  static const String _autosaveKey = 'african_empires_campaign_autosave';

  static Future<void> save(Map<String, dynamic> payload, {int slot = 1}) async {
    if (slot < 1 || slot > 3) throw ArgumentError.value(slot, 'slot');
    final prefs = await SharedPreferences.getInstance();
    final envelope = <String, dynamic>{
      'version': currentVersion,
      'savedAt': DateTime.now().toUtc().toIso8601String(),
      'payload': payload,
    };
    final encoded = jsonEncode(envelope);
    await prefs.setString('$_prefix$slot', encoded);
    await prefs.setString(_autosaveKey, encoded);
  }

  static Future<void> autosave(Map<String, dynamic> payload) async {
    final prefs = await SharedPreferences.getInstance();
    final envelope = <String, dynamic>{
      'version': currentVersion,
      'savedAt': DateTime.now().toUtc().toIso8601String(),
      'payload': payload,
    };
    await prefs.setString(_autosaveKey, jsonEncode(envelope));
  }

  static Future<Map<String, dynamic>?> load({int slot = 1}) async {
    if (slot < 1 || slot > 3) throw ArgumentError.value(slot, 'slot');
    final prefs = await SharedPreferences.getInstance();
    return _decode(prefs.getString('$_prefix$slot'));
  }

  static Future<Map<String, dynamic>?> loadAutosave() async {
    final prefs = await SharedPreferences.getInstance();
    return _decode(prefs.getString(_autosaveKey));
  }

  static Future<List<Map<String, dynamic>?>> listSlots() async {
    final prefs = await SharedPreferences.getInstance();
    return [for (var slot = 1; slot <= 3; slot++) _decode(prefs.getString('$_prefix$slot'))];
  }

  static Future<void> deleteSlot(int slot) async {
    if (slot < 1 || slot > 3) throw ArgumentError.value(slot, 'slot');
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_prefix$slot');
  }

  static Future<void> deleteAutosave() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_autosaveKey);
  }

  static Map<String, dynamic>? _decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic> ||
          decoded['version'] != currentVersion ||
          decoded['payload'] is! Map<String, dynamic>) {
        return null;
      }
      return <String, dynamic>{
        'savedAt': decoded['savedAt']?.toString() ?? '',
        ...decoded['payload'] as Map<String, dynamic>,
      };
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }
}

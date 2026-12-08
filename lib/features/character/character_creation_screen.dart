import 'package:flutter/material.dart';
import '../world_map/world_map_home_screen.dart';
import '../../ui/app_theme.dart';
import '../../widgets/character_portrait.dart';

class CharacterCreationScreen extends StatefulWidget {
  const CharacterCreationScreen({super.key, this.startingPolity = 'Oyo polity', this.startingRulerTitle = 'Ruler'});
  final String startingPolity, startingRulerTitle;
  @override
  State<CharacterCreationScreen> createState() =>
      _CharacterCreationScreenState();
}

class _CharacterCreationScreenState extends State<CharacterCreationScreen> {
  final nameController = TextEditingController(text: 'Aderonke');
  String background = 'Administrative household';
  String ambition = 'Earn trust through service';
  String position = 'Ruler';
  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: const Text('CREATE YOUR CHARACTER',
                style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w800))),
        body: SafeArea(
            child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
              Container(
                height: 170,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFF35483A), Color(0xFF17221D)]),
                    border: Border.all(
                        color: EmpireColors.goldMuted.withValues(alpha: .6))),
                child: Stack(children: [
                  Positioned(
                      right: 20,
                      bottom: 0,
                      child: CharacterPortrait(seed:'${nameController.text} · ${widget.startingPolity}',size:132)),
                  const Positioned(
                      left: 18,
                      bottom: 18,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('YOUR STORY BEGINS',
                                style: TextStyle(
                                    color: EmpireColors.gold,
                                    fontSize: 9,
                                    letterSpacing: 1.8,
                                    fontWeight: FontWeight.w800)),
                            SizedBox(height: 6),
                            Text('A life within\na changing world',
                                style: TextStyle(
                                    color: EmpireColors.ivory,
                                    fontSize: 23,
                                    height: 1.08,
                                    fontWeight: FontWeight.w800)),
                          ])),
                ]),
              ),
              const SizedBox(height: 23),
              const _FieldLabel('CHARACTER NAME'),
              const SizedBox(height: 8),
              TextField(
                  controller: nameController,
                  maxLength: 24,
                  decoration: const InputDecoration(
                      hintText: 'Enter a name',
                      counterText: '',
                      filled: true,
                      fillColor: EmpireColors.panel,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(13)),
                          borderSide: BorderSide.none))),
              const SizedBox(height: 18),
              const _FieldLabel('SOCIAL BACKGROUND'),
              const SizedBox(height: 8),
              _ChoiceGroup(
                  value: background,
                  options: const [
                    'Administrative household',
                    'Merchant family',
                    'Craft community',
                    'Rural household'
                  ],
                  onChanged: (value) => setState(() => background = value)),
              const SizedBox(height: 18),
              const _FieldLabel('STARTING POSITION'),
              const SizedBox(height: 8),
              _ChoiceGroup(value: position, options: const ['Ruler', 'Royal family member', 'Noble / local ruler', 'Palace servant', 'Soldier / royal guard', 'Merchant', 'Scholar', 'Ordinary subject'], onChanged: (value) => setState(() => position = value)),
              const SizedBox(height: 18),
              const _FieldLabel('PERSONAL AMBITION'),
              const SizedBox(height: 8),
              _ChoiceGroup(
                  value: ambition,
                  options: const [
                    'Earn trust through service',
                    'Build commercial influence',
                    'Become a respected scholar',
                    'Strengthen my community'
                  ],
                  onChanged: (value) => setState(() => ambition = value)),
              const SizedBox(height: 14),
              const Text(
                  'This is the fictional sandbox character setup. Historical character origins will use period-specific, researched options.',
                  style: TextStyle(
                      color: EmpireColors.goldMuted,
                      fontSize: 11,
                      height: 1.45)),
              const SizedBox(height: 24),
              FilledButton(
                  onPressed: () {
                    final name = nameController.text.trim().isEmpty
                        ? 'Aderonke'
                        : nameController.text.trim();
                    Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                            builder: (_) => WorldMapHomeScreen(playerName: name, startingPolity: widget.startingPolity, playerRole: position, startingRulerTitle: widget.startingRulerTitle)),
                        (route) => false);
                  },
                  child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('ENTER THE LIVING WORLD'),
                        SizedBox(width: 9),
                        Icon(Icons.arrow_forward, size: 17)
                      ])),
            ])),
      );
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Text(text,
      style: const TextStyle(
          color: EmpireColors.gold,
          fontSize: 10,
          letterSpacing: 1.5,
          fontWeight: FontWeight.w800));
}

class _ChoiceGroup extends StatelessWidget {
  const _ChoiceGroup(
      {required this.value, required this.options, required this.onChanged});
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => Column(
          children: options.map((option) {
        final active = option == value;
        return Padding(
            padding: const EdgeInsets.only(bottom: 7),
            child: Material(
              color: active ? const Color(0xFF26352B) : EmpireColors.panel,
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                onTap: () => onChanged(option),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 13),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: active ? EmpireColors.gold : EmpireColors.line,
                          width: active ? 1 : .6)),
                  child: Row(children: [
                    Icon(
                        active
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: active ? EmpireColors.gold : EmpireColors.muted,
                        size: 18),
                    const SizedBox(width: 11),
                    Expanded(
                        child: Text(option,
                            style: const TextStyle(
                                color: EmpireColors.ivory,
                                fontSize: 12,
                                fontWeight: FontWeight.w600))),
                  ]),
                ),
              ),
            ));
      }).toList());
}

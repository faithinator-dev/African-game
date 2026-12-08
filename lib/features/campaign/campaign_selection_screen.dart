import 'package:flutter/material.dart';
import '../../ui/app_theme.dart';
import '../character/character_creation_screen.dart';
import '../world_map/africa_atlas_screen.dart';

class CampaignSelectionScreen extends StatefulWidget {
  const CampaignSelectionScreen({super.key});
  @override
  State<CampaignSelectionScreen> createState() =>
      _CampaignSelectionScreenState();
}

class _CampaignSelectionScreenState extends State<CampaignSelectionScreen> {
  String selected = 'sandbox';
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
            title: const Text('CHOOSE YOUR WORLD',
                style: TextStyle(
                    fontSize: 12,
                    letterSpacing: 1.8,
                    fontWeight: FontWeight.w800))),
        body: SafeArea(
            child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
              const Text('Every age has\nits own story.',
                  style: TextStyle(
                      fontSize: 32,
                      height: 1.1,
                      fontWeight: FontWeight.w800,
                      color: EmpireColors.ivory)),
              const SizedBox(height: 10),
              const Text(
                  'Choose a starting experience. Historical campaigns will unlock as their research and content are completed.',
                  style: TextStyle(color: EmpireColors.muted, height: 1.5)),
              const SizedBox(height: 24),
              _CampaignCard(
                  eyebrow: 'OPEN-ENDED EXPERIENCE',
                  title: 'The Living World',
                  description:
                      'Begin in a fictional demonstration world. Characters, factions and settlements continue to pursue their own interests.',
                  footer: 'AVAILABLE NOW · SANDBOX PROTOTYPE',
                  icon: Icons.public,
                  selected: selected == 'sandbox',
                  onTap: () => setState(() => selected = 'sandbox')),
              const SizedBox(height: 14),
              _CampaignCard(
                  eyebrow: 'HISTORICAL SHOWCASE',
                  title: 'The Oyo Empire',
                  description:
                      'A researched, period-specific campaign exploring Oyo institutions, political relationships and regional history.',
                  footer: 'IN DEVELOPMENT · NOT YET PLAYABLE',
                  icon: Icons.account_balance,
                  selected: false,
                  available: false,
                  onTap: () {}),
              const SizedBox(height: 14),
              _CampaignCard(
                  eyebrow: 'CONTINENT-WIDE ATLAS',
                  title: 'Explore African histories',
                  description:
                      'Discover societies and historical periods across the continent through the developing historical atlas.',
                  footer: 'IN DEVELOPMENT',
                  icon: Icons.map_outlined,
                  selected: false,
                  available: false,
                  onTap: () {}),
              const SizedBox(height: 26),
              FilledButton(
                  onPressed: selected == 'sandbox'
                      ? () => Navigator.of(context).push(MaterialPageRoute(
                          builder: (_) => const CharacterCreationScreen()))
                      : null,
                  child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('CONTINUE'),
                        SizedBox(width: 9),
                        Icon(Icons.arrow_forward, size: 17)
                      ])),
              const SizedBox(height: 10),
              const Text(
                  'Historical options are labelled honestly while their research is underway.',
                  textAlign: TextAlign.center,
                  style:
                      TextStyle(color: EmpireColors.goldMuted, fontSize: 10)),
            ])),
      );
}

class _CampaignCard extends StatelessWidget {
  const _CampaignCard(
      {required this.eyebrow,
      required this.title,
      required this.description,
      required this.footer,
      required this.icon,
      required this.selected,
      required this.onTap,
      this.available = true});
  final String eyebrow, title, description, footer;
  final IconData icon;
  final bool selected, available;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Opacity(
      opacity: available ? 1 : .62,
      child: Material(
        color: selected ? const Color(0xFF26352B) : EmpireColors.panel,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: available ? onTap : null,
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: selected ? EmpireColors.gold : EmpireColors.line,
                    width: selected ? 1.3 : .7)),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                        color: EmpireColors.gold.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(12)),
                    child: Icon(icon, color: EmpireColors.gold)),
                const Spacer(),
                if (selected)
                  const Icon(Icons.check_circle, color: EmpireColors.gold),
                if (!available)
                  const Icon(Icons.lock_outline,
                      color: EmpireColors.goldMuted, size: 18),
              ]),
              const SizedBox(height: 15),
              Text(eyebrow,
                  style: const TextStyle(
                      color: EmpireColors.gold,
                      fontSize: 9,
                      letterSpacing: 1.5,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 5),
              Text(title,
                  style: const TextStyle(
                      color: EmpireColors.ivory,
                      fontSize: 20,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 7),
              Text(description,
                  style: const TextStyle(
                      color: EmpireColors.muted, fontSize: 12, height: 1.5)),
              const SizedBox(height: 13),
              Text(footer,
                  style: const TextStyle(
                      color: EmpireColors.goldMuted,
                      fontSize: 9,
                      letterSpacing: 1.1,
                      fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      ));
}

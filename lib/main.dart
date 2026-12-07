import 'package:flutter/material.dart';
import 'game/game_engine.dart';

void main() => runApp(const AfricanEmpiresApp());

class AfricanEmpiresApp extends StatelessWidget {
  const AfricanEmpiresApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'African Empires',
    theme: ThemeData(brightness: Brightness.dark, scaffoldBackgroundColor: const Color(0xFF101A19), colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFD8B56D), brightness: Brightness.dark), useMaterial3: true),
    home: const GameHome(),
  );
}

class GameHome extends StatefulWidget {
  const GameHome({super.key});
  @override
  State<GameHome> createState() => _GameHomeState();
}

class _GameHomeState extends State<GameHome> {
  late GameState game;
  int tab = 0;
  @override
  void initState() { super.initState(); game = GameState.newGame(); }
  void perform(String action) => setState(() => game.act(action));

  @override
  Widget build(BuildContext context) {
    final pages = [_worldPage(), _peoplePage(), _chroniclePage()];
    return Scaffold(
      appBar: AppBar(
        title: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('AFRICAN EMPIRES', style: TextStyle(fontSize: 13, letterSpacing: 2, fontWeight: FontWeight.bold)),
          Text('THE LIVING WORLD', style: TextStyle(fontSize: 10, letterSpacing: 1.5, color: Color(0xFFD8B56D))),
        ]),
        actions: [
          IconButton(tooltip: 'Advance one day', onPressed: () => setState(game.advanceDay), icon: const Icon(Icons.fast_forward)),
          IconButton(tooltip: 'Restart campaign', onPressed: () => setState(() { game = GameState.newGame(); tab = 0; }), icon: const Icon(Icons.refresh)),
        ],
      ),
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v), destinations: const [
        NavigationDestination(icon: Icon(Icons.public), label: 'World'),
        NavigationDestination(icon: Icon(Icons.groups), label: 'People'),
        NavigationDestination(icon: Icon(Icons.menu_book), label: 'Chronicle'),
      ]),
    );
  }

  Widget _worldPage() => ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: [
    Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(borderRadius: BorderRadius.circular(18), gradient: const LinearGradient(colors: [Color(0xFF29433B), Color(0xFF192725)]), border: Border.all(color: const Color(0xFF526B58))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('CAMPAIGN CALENDAR', style: TextStyle(color: Color(0xFFD8B56D), letterSpacing: 1.6, fontSize: 10, fontWeight: FontWeight.bold)),
      const SizedBox(height: 5), Text(game.dateLabel, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const Text('Fictional calendar · Sandbox prototype', style: TextStyle(color: Colors.white60, fontSize: 12)),
    ]),
    ),
    const SizedBox(height: 12),
    GridView.count(crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), childAspectRatio: 2.5, crossAxisSpacing: 8, mainAxisSpacing: 8, children: [
      _StatCard(label: 'FOOD RESERVES', value: '${game.food}', icon: Icons.grass),
      _StatCard(label: 'HOUSEHOLD WEALTH', value: '${game.wealth}', icon: Icons.account_balance_wallet),
      _StatCard(label: 'INFLUENCE', value: '${game.influence} / 100', icon: Icons.bolt),
      _StatCard(label: 'LEGITIMACY', value: '${game.legitimacy} / 100', icon: Icons.verified_user),
    ]),
    const SizedBox(height: 18),
    const _SectionTitle('THE ROYAL ADMINISTRATION', subtitle: 'A fictional demonstration scenario'),
    Card(child: Padding(padding: const EdgeInsets.all(16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('The Weight of the Council', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('You are ${game.playerName}, from an ${game.origin.toLowerCase()}. Your current position is ${game.role}. The kingdom continues to change around you.', style: const TextStyle(height: 1.5, color: Colors.white70)),
      const SizedBox(height: 14),
      const Text('LATEST REPORT', style: TextStyle(color: Color(0xFFD8B56D), fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6), Text(game.reports.first.title, style: const TextStyle(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4), Text(game.reports.first.body, style: const TextStyle(height: 1.45, color: Colors.white70)),
    ]))),
    const SizedBox(height: 18),
    const _SectionTitle('YOUR AVAILABLE ACTIONS', subtitle: 'Choose an action; time passes and other actors continue independently.'),
    const SizedBox(height: 8),
    _ActionTile(icon: Icons.storefront, title: 'Investigate the merchants', description: 'Hear concerns about market activity.', onTap: () => perform('commerce')),
    _ActionTile(icon: Icons.account_balance, title: 'Meet the provincial delegation', description: 'Listen to its request for local authority.', onTap: () => perform('province')),
    _ActionTile(icon: Icons.handshake, title: 'Receive the foreign envoy', description: 'Open diplomatic discussions.', onTap: () => perform('envoy')),
    _ActionTile(icon: Icons.groups_2, title: 'Request a council briefing', description: 'Learn about political divisions.', onTap: () => perform('council')),
    _ActionTile(icon: Icons.inventory_2, title: 'Support market food supply', description: 'Spend 8 wealth to add 12 food.', onTap: () => perform('market')),
    _ActionTile(icon: Icons.description, title: 'Submit a provincial petition', description: 'Add your voice to the council agenda.', onTap: () => perform('petition')),
    _ActionTile(icon: Icons.visibility, title: 'Observe and listen', description: 'Spend time learning the political landscape.', onTap: () => perform('rest')),
    const SizedBox(height: 18),
    const _SectionTitle('WORLD INTELLIGENCE', subtitle: 'Developments beyond your direct control'),
    ...game.reports.take(4).map((r) => _ReportTile(report: r)),
  ]);

  Widget _peoplePage() => ListView(padding: const EdgeInsets.all(16), children: [
    const _SectionTitle('PEOPLE & FACTIONS', subtitle: 'They have interests of their own. Their trust and influence change over time.'),
    const SizedBox(height: 12),
    ...game.actors.map((a) => Card(child: Padding(padding: const EdgeInsets.all(14), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        CircleAvatar(backgroundColor: const Color(0xFF30463B), child: Icon(a.kind == ActorKind.character ? Icons.person : a.kind == ActorKind.faction ? Icons.groups : Icons.location_city, color: const Color(0xFFD8B56D))),
        const SizedBox(width: 10), Expanded(child: Text(a.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
        Text(a.mood.toUpperCase(), style: const TextStyle(fontSize: 9, letterSpacing: 1, color: Color(0xFFD8B56D))),
      ]),
      const SizedBox(height: 10), Text(a.goal, style: const TextStyle(color: Colors.white70)),
      const SizedBox(height: 10), _Meter(label: 'Trust', value: a.trust),
      const SizedBox(height: 6), _Meter(label: 'Influence', value: a.influence),
    ])))),
  ]);

  Widget _chroniclePage() => ListView(padding: const EdgeInsets.all(16), children: [
    const _SectionTitle('THE CHRONICLE', subtitle: 'A record of your decisions and the world’s independent developments.'),
    const SizedBox(height: 12),
    if (game.chronicle.isEmpty) const Card(child: Padding(padding: EdgeInsets.all(18), child: Text('Your chronicle begins when you take your first action.')))
    else ...game.chronicle.map((entry) => Card(child: Padding(padding: const EdgeInsets.all(14), child: Text(entry, style: const TextStyle(height: 1.45))))),
  ]);
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title, {this.subtitle});
  final String title; final String? subtitle;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(title, style: const TextStyle(fontSize: 12, letterSpacing: 1.4, fontWeight: FontWeight.bold, color: Color(0xFFD8B56D))),
    if (subtitle != null) ...[const SizedBox(height: 4), Text(subtitle!, style: const TextStyle(fontSize: 12, color: Colors.white60))],
  ]);
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.title, required this.description, required this.onTap});
  final IconData icon; final String title; final String description; final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(onTap: onTap, leading: Icon(icon, color: const Color(0xFFD8B56D)), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(description, style: const TextStyle(color: Colors.white60, fontSize: 12)), trailing: const Icon(Icons.chevron_right, color: Colors.white38)));
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.icon});
  final String label; final String value; final IconData icon;
  @override
  Widget build(BuildContext context) => Card(child: Padding(padding: const EdgeInsets.all(11), child: Row(children: [
    Icon(icon, color: const Color(0xFFD8B56D), size: 20), const SizedBox(width: 9),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(label, style: const TextStyle(fontSize: 9, letterSpacing: .8, color: Colors.white54)),
      const SizedBox(height: 3), Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
    ])),
  ])));
}

class _ReportTile extends StatelessWidget {
  const _ReportTile({required this.report});
  final WorldReport report;
  @override
  Widget build(BuildContext context) => Card(child: ListTile(dense: true, leading: const Icon(Icons.article_outlined, color: Color(0xFFD8B56D)), title: Text(report.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)), subtitle: Text('Day ${report.day} · ${report.body}', maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, color: Colors.white60))));
}

class _Meter extends StatelessWidget {
  const _Meter({required this.label, required this.value});
  final String label; final int value;
  @override
  Widget build(BuildContext context) => Row(children: [
    SizedBox(width: 65, child: Text(label, style: const TextStyle(fontSize: 11, color: Colors.white60))),
    Expanded(child: ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: value / 100, minHeight: 6, backgroundColor: Colors.white12, color: const Color(0xFFD8B56D)))),
    const SizedBox(width: 8), Text('$value', style: const TextStyle(fontSize: 11)),
  ]);
}

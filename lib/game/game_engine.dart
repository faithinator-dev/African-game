import 'dart:math';

enum ActorKind { character, faction, settlement }
enum ReportKind { personal, diplomacy, economy, politics, world }

class WorldReport {
  WorldReport(this.day, this.title, this.body, this.kind);
  final int day;
  final String title;
  final String body;
  final ReportKind kind;
}

class WorldActor {
  WorldActor({required this.id, required this.name, required this.kind, required this.goal, required this.trust, required this.influence, this.mood = 'watchful'});
  final String id;
  final String name;
  final ActorKind kind;
  final String goal;
  int trust;
  int influence;
  String mood;
}

class GameState {
  GameState({required this.playerName, required this.origin, this.startingPolity = 'Oyo polity', this.ambition = 'Earn trust through service', required this.role, required this.day, required this.food, required this.wealth, required this.influence, required this.legitimacy, required this.reports, required this.actors});
  final String playerName;
  final String origin;
  final String startingPolity;
  final String ambition;
  String role;
  int day;
  int food;
  int wealth;
  int influence;
  int legitimacy;
  final List<WorldReport> reports;
  final List<WorldActor> actors;
  final List<String> chronicle = [];
  final Random _random = Random(17);
  String get dateLabel => 'Year 1 · Day $day';

  static GameState newGame({String playerName = 'Aderonke', String origin = 'Administrative household', String startingPolity = 'Oyo polity', String ambition = 'Earn trust through service'}) => GameState(
    playerName: playerName, origin: origin, startingPolity: startingPolity, ambition: ambition, role: 'Junior royal administrator', day: 1, food: 68, wealth: 42, influence: 12, legitimacy: 55,
    reports: [WorldReport(1, 'A difficult morning at the court', 'Three reports have reached the royal administration: merchants describe weaker market activity, a provincial delegation seeks greater local authority, and an envoy from a neighbouring polity requests an audience.', ReportKind.politics)],
    actors: [
      WorldActor(id: 'counsellor', name: 'Chief Adviser Ikenna', kind: ActorKind.character, goal: 'Preserve influence in the royal council', trust: 52, influence: 78),
      WorldActor(id: 'merchant', name: 'Guild of Market Traders', kind: ActorKind.faction, goal: 'Protect commercial access and predictable exchange', trust: 48, influence: 61),
      WorldActor(id: 'province', name: 'Ibara Provincial Delegation', kind: ActorKind.faction, goal: 'Secure recognition of local decision-making', trust: 35, influence: 55),
      WorldActor(id: 'envoy', name: 'Envoy Nalia', kind: ActorKind.character, goal: 'Establish a mutually beneficial agreement', trust: 50, influence: 45),
      WorldActor(id: 'settlement', name: 'Odo Market Town', kind: ActorKind.settlement, goal: 'Maintain food security and attract commerce', trust: 50, influence: 40),
    ],
  );

  WorldActor actor(String id) => actors.firstWhere((a) => a.id == id);

  void act(String actionId) {
    switch (actionId) {
      case 'commerce':
        actor('merchant').trust += 12; wealth += 5; influence += 2;
        _add('You met the traders', 'The traders shared their concerns. Their confidence in your willingness to listen has improved. You recorded a proposal to review market levies.', ReportKind.economy);
        break;
      case 'province':
        actor('province').trust += 10; legitimacy += 3;
        _add('A provincial audience', 'The delegation described its concerns. You promised to present the request to the appropriate authorities rather than promising powers you do not hold.', ReportKind.politics);
        break;
      case 'envoy':
        actor('envoy').trust += 8; influence += 3;
        _add('The envoy was received', 'The envoy proposed opening talks about safer commercial exchange. No agreement has been signed; further negotiation is required.', ReportKind.diplomacy);
        break;
      case 'council':
        actor('counsellor').trust += 7; influence += 2;
        _add('A briefing from the adviser', 'You learned that the council is divided. Some members favour local concessions, while others fear weakening central authority.', ReportKind.personal);
        break;
      case 'market':
        if (wealth >= 8) { wealth -= 8; food += 12; _add('Investment in market supply', 'You used available funds to support the movement of food into the market. Supplies improved, though the cost reduced your reserves.', ReportKind.economy); }
        else { _add('Investment postponed', 'Your available wealth is insufficient to fund this proposal.', ReportKind.economy); }
        break;
      case 'petition':
        influence += 2; actor('province').trust += 4;
        _add('Petition submitted', 'You submitted a carefully worded petition for the council to consider. Its decision is not guaranteed.', ReportKind.politics);
        break;
      case 'rest':
        legitimacy += 1;
        _add('A day of observation', 'You spent the day listening, reviewing correspondence and learning which people shape decisions around the court.', ReportKind.personal);
        break;
    }
    _clampStats();
    advanceDay();
  }

  void advanceDay() {
    day++;
    if (_random.nextInt(3) == 0) {
      final merchant = actor('merchant');
      merchant.mood = merchant.trust > 55 ? 'optimistic' : 'cautious';
      if (merchant.trust > 55) { wealth += 1; _add('Independent merchant activity', 'The traders arranged a small exchange on their own initiative. Commercial confidence is beginning to recover.', ReportKind.world); }
      else { _add('Merchant activity slows', 'Traders are delaying some commitments while they assess local conditions.', ReportKind.world); }
    }
    if (_random.nextInt(4) == 0) {
      actor('province').influence += 2;
      _add('Provincial delegation meets locally', 'The provincial representatives held their own meeting and coordinated their position before the next royal audience.', ReportKind.politics);
    }
    if (_random.nextInt(3) == 0) {
      actor('settlement').influence += 1; food -= 1;
      _add('Settlement report', 'Odo Market Town reports ordinary population and market activity. Local conditions continue to evolve beyond the court.', ReportKind.world);
    }
    if (day % 5 == 0) _add('A new council session approaches', 'The royal administration is preparing its next meeting. Unresolved petitions and commercial concerns remain on the agenda.', ReportKind.politics);
    _clampStats();
  }

  void _add(String title, String body, ReportKind kind) {
    reports.insert(0, WorldReport(day, title, body, kind));
    chronicle.insert(0, 'Day $day — $title: $body');
  }

  void _clampStats() {
    food = food.clamp(0, 999); wealth = wealth.clamp(0, 999); influence = influence.clamp(0, 100); legitimacy = legitimacy.clamp(0, 100);
    for (final a in actors) { a.trust = a.trust.clamp(0, 100); a.influence = a.influence.clamp(0, 100); }
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/phase_five_simulation.dart';
import 'package:african_empires/game/empire_systems.dart';

void main() {
 group('PhaseFiveState', () {
  test('advances one day per tick and supports 3x and 5x externally', () {
   final state=PhaseFiveState();
   state.advanceDay();
   expect(state.day,2);
   state.speed=3;
   for(var i=0;i<state.speed;i++){state.advanceDay();}
   expect(state.day,5);
   state.speed=5;
   for(var i=0;i<state.speed;i++){state.advanceDay();}
   expect(state.day,10);
  });
  test('law review becomes due after four 365-day years', () {
   final state=PhaseFiveState();
   for(var i=0;i<1460;i++){state.advanceDay();}
   expect(state.lawReviewDue,isTrue);
   state.reviewLaws();
   expect(state.lawReviewDue,isFalse);
  });
  test('enforces two trade agreements and one military pact', () {
   final state=PhaseFiveState();
   expect(state.signTrade(),isTrue);
   expect(state.signTrade(),isTrue);
   expect(state.signTrade(),isFalse);
   expect(state.signMilitaryPact(),isTrue);
   expect(state.signMilitaryPact(),isFalse);
  });
  test('hidden plot is not exposed until detection is sufficient', () {
   final state=PhaseFiveState();
   state.generateRivalPlot();
   expect(state.rivalPlotDiscovered,isFalse);
   expect(state.investigatePlot(),isFalse);
   state.playerDetection=90;
   expect(state.investigatePlot(),isTrue);
   expect(state.rivalPlotDiscovered,isTrue);
  });
  test('powerful low-loyalty ruler can autonomously raise a throne claim', () {
   final state=PhaseFiveState();
   for(var i=0;i<30;i++){state.advanceDay();}
   expect(state.throneClaims,hasLength(1));
   expect(state.throneClaims.first.claimant,'Adeyemi Akinyemi');
  });
  test('covert plot can succeed as an abstract political removal', () {
   final state=PhaseFiveState();
   state.empire.joinGuild(GuildKind.spyNetwork);
   expect(state.startCovertPlot('Adeyemi Akinyemi'),isTrue);
   final plot=state.covertPlots.single;
   expect(state.hireCovertAgent(plot.id),isTrue);
   expect(state.resolveCovertPlot(plot.id),isTrue);
   expect(plot.succeeded,isTrue);
   expect(state.people.firstWhere((p)=>p.name=='Adeyemi Akinyemi').removedFromCourt,isTrue);
  });
  test('failed covert plot can expose sponsor and damage relationship', () {
   final state=PhaseFiveState();
   state.playerIntrigue=20;
   state.empire.joinGuild(GuildKind.spyNetwork);
   state.startCovertPlot('Adeyemi Akinyemi');
   final plot=state.covertPlots.single;
   state.hireCovertAgent(plot.id);
   expect(state.resolveCovertPlot(plot.id),isFalse);
   expect(plot.sponsorExposed,isTrue);
   final target=state.people.firstWhere((p)=>p.name=='Adeyemi Akinyemi');
   expect(target.stats.trust,22);
   expect(target.stats.loyalty,23);
  });
  test('low loyalty subordinate ruler can trigger an internal conflict and settle it', () {
   final state=PhaseFiveState();
   expect(state.startInternalConflict(),isTrue);
   expect(state.internalConflicts,hasLength(1));
   state.settleInternalConflict(negotiated:true);
   expect(state.internalConflicts.first.resolved,isTrue);
  });
  test('war campaigns and throne claims create news records', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   state.raiseThroneClaim('A rival claimant','recognised lineage',70);
   expect(state.wars,hasLength(1));
   expect(state.throneClaims,hasLength(1));
   expect(state.news.length,2);
  });
  test('technology upgrades spend knowledge and increase branch level', () {
   final state=PhaseFiveState();
   expect(state.upgradeTechnology('Agriculture'),isTrue);
   expect(state.technologyLevels['Agriculture'],1);
   expect(state.knowledge,7);
   expect(state.upgradeTechnology('Agriculture'),isTrue);
   expect(state.upgradeTechnology('Agriculture'),isFalse);
  });
  test('global starter list has multiple world regions', () {
   expect(historicalStates1500.map((s)=>s.region).toSet().length,greaterThan(5));
  });
  test('all initial court people have full profiles and distinct names', () {
   final state=PhaseFiveState();
   expect(state.people.map((person)=>person.name).toSet().length,state.people.length);
   expect(state.people.every((person)=>person.name.trim().split(' ').length>=2),isTrue);
   expect(state.people.every((person)=>person.biography.isNotEmpty && person.traits.isNotEmpty),isTrue);
   expect(state.people.first.role,contains('Chief Adviser'));
   final allNamedPeople=[...state.people.map((p)=>p.name),...state.empire.heroes.map((p)=>p.name),...state.empire.generals.map((p)=>p.name),...state.empire.spies.map((p)=>p.name)];
   expect(allNamedPeople.toSet().length,allNamedPeople.length);
  });
  test('generated people receive a full identity and unique name', () {
   final state=PhaseFiveState();
   state.addGeneratedPerson(culture:'yoruba',role:'Royal secretary',rank:PoliticalRank.official);
   final person=state.people.last;
   expect(person.name.split(' ').length,greaterThanOrEqualTo(2));
   expect(person.role,'Royal secretary');
   expect(person.biography,contains('Royal secretary'));
   expect(person.age,inInclusiveRange(18,62));
  });
  test('pregnancy event is dated from announcement', () {
   final state=PhaseFiveState();
   state.announcePregnancy();
   for(var i=0;i<279;i++){state.advanceDay();}
   expect(state.children,0);
   state.advanceDay();
   expect(state.children,1);
   expect(state.spousePregnant,isFalse);
  });
 });
}

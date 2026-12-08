import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/phase_five_simulation.dart';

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
   expect(state.throneClaims.first.claimant,'Provincial King');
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

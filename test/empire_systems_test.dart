import 'package:flutter_test/flutter_test.dart';
import 'package:african_empires/game/empire_systems.dart';
import 'package:african_empires/game/phase_five_simulation.dart';

void main() {
  group('Empire political systems', () {
    test('a formal claim meeting and council approval are required before war', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      final claim = empire.fileClaim(
        id: 'claim-1',
        target: 'River market',
        opponentRealm: 'Neighbouring Kingdom',
        scope: ClaimScope.city,
        basis: 'Historic jurisdiction',
        day: 1,
      )!;
      expect(empire.canLaunchClaimedCampaign(claim.id, day: 2), isFalse);
      expect(empire.holdClaimMeeting(claim.id, 2), isTrue);
      expect(empire.canLaunchClaimedCampaign(claim.id, day: 3), isFalse);
      expect(empire.resolveClaim(claim.id, accepted: true, day: 3), isTrue);
      expect(empire.canLaunchClaimedCampaign(claim.id, day: 4), isTrue);
      expect(claim.campaignStarted, isTrue);
      expect(empire.fileClaim(id: 'claim-2', target: 'Another city', opponentRealm: 'Another rival', scope: ClaimScope.city, basis: 'New claim', day: 5), isNotNull);
    });

    test('a claim filed during a truce can wait until the three-year truce ends', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      empire.recordCampaignPeace('Neighbouring Kingdom', 10);
      final claim = empire.fileClaim(
        id: 'claim-during-truce',
        target: 'Frontier town',
        opponentRealm: 'Neighbouring Kingdom',
        scope: ClaimScope.rulingTerritory,
        basis: 'Dynastic claim',
        day: 100,
      )!;
      empire.holdClaimMeeting(claim.id, 101);
      empire.resolveClaim(claim.id, accepted: true, day: 102);
      expect(empire.canLaunchClaimedCampaign(claim.id, day: 1104), isFalse);
      expect(empire.canLaunchClaimedCampaign(claim.id, day: 1105), isTrue);
    });

    test('claims expire after four years and duplicate active claims are rejected', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      final claim = empire.fileClaim(id: 'c1', target: 'City A', opponentRealm: 'Rival', scope: ClaimScope.city, basis: 'Claim', day: 1)!;
      expect(empire.fileClaim(id: 'c2', target: 'City A', opponentRealm: 'Rival', scope: ClaimScope.city, basis: 'Claim', day: 2), isNull);
      expect(empire.holdClaimMeeting(claim.id, 1462), isFalse);
      empire.expireTimedRecords(1462);
      expect(empire.claims, isEmpty);
    });

    test('truces last 1095 days and expire automatically', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      empire.recordCampaignPeace('Rival', 20);
      expect(empire.truceEndDay('Rival'), 1115);
      expect(20 < empire.truceEndDay('Rival'), isTrue);
      expect(1115 < empire.truceEndDay('Rival'), isFalse);
      empire.expireTimedRecords(1115);
      expect(empire.truceEndDay('Rival'), 0);
    });
  });

  group('Empire economy, rulers and armies', () {
    test('coin yield rises with prosperity and public support', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      final territory = empire.territories.first;
      final initial = territory.dailyCoinYield;
      territory.publicSupport = 95;
      territory.prosperity = 90;
      expect(territory.dailyCoinYield, greaterThan(initial));
      expect(empire.totalCoinYield, greaterThan(0));
    });

    test('title grants stop at three and concentration reduces relationships', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Emperor');
      empire.relations['Kingdom A'] = RealmRelation(otherRealm: 'Kingdom A', trust: 80, respect: 80);
      final first = empire.territories[0];
      final second = empire.territories[1];
      expect(empire.grantRulership(first, 'King A'), isTrue);
      expect(empire.grantRulership(second, 'King B'), isTrue);
      expect(empire.heldTitles, 3);
      expect(empire.relations['Kingdom A']!.trust, 72);
      expect(empire.grantRulership(empire.territories[2], 'King C'), isFalse);
    });

    test('subordinate rulers provide default army groups', () {
      final empire = EmpireSystems(playerRealm: 'Empire', playerRole: 'Emperor');
      expect(empire.armyGroupCountFor('Imperial court'), 3);
    });

    test('kings can train city guards while imperial elite formations are restricted', () {
      final empire = EmpireSystems(playerRealm: 'Kingdom', playerRole: 'King');
      expect(empire.trainElite(unitName: 'Elite army', day: 1, years: 2, emperor: false), isFalse);
      expect(empire.trainElite(unitName: 'Elite city guard', day: 1, years: 2, emperor: false), isTrue);
      expect(empire.startSkillTraining(skill: 'Military studies', day: 1, years: 3), isTrue);
      expect(empire.completeTraining(1 + 3 * 365), isTrue);
    });

    test('city leaderboards can rank trade, government and military', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      expect(empire.leadersBy('trade').first.city, 'River market');
      expect(empire.leadersBy('war').first.city, 'Frontier town');
    });

    test('NPC generator uses the cultural name registry and adds a person', () {
      final state=PhaseFiveState();
      final initialCount=state.people.length;
      state.addGeneratedPerson(culture:'yoruba',role:'Court visitor');
      expect(state.people, hasLength(initialCount+1));
      expect(state.people.last.name, contains(' '));
      expect(state.news.first.title, 'A new person arrives');
    });
    test('personal religion, imperial petition and ruler gold request are available', () {
      final subject = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Palace servant');
      expect(subject.changePlayerReligion('Islam'), isTrue);
      expect(subject.playerReligion, 'Islam');
      expect(subject.petitionForImperialTitle(), isTrue);
      expect(subject.requestGoldFromRuler(), isTrue);
      final emperor = EmpireSystems(playerRealm: 'Empire', playerRole: 'Emperor');
      expect(emperor.petitionForImperialTitle(), isFalse);
    });
    test('changing a territory religion updates the whole territory record', () {
      final empire = EmpireSystems(playerRealm: 'Oyo', playerRole: 'Ruler');
      empire.updateCityFaith('river-city', 'Islam');
      expect(empire.territories.firstWhere((t) => t.id == 'river-city').religion, 'Islam');
    });
  });
}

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
  test('dynasty records are individual, validated and survive save/load', () {
   final state=PhaseFiveState(playerName:'Akin',startingPolity:'Oyo polity');
   expect(state.dynastyMembers,hasLength(1));
   expect(state.dynastyMembers.single.name,'Akin');
   expect(state.dynastyMembers.single.relationship,'Ruler');
   expect(state.dynastyMembers.single.isHistoricalRecord,isFalse);
   expect(state.addDynastyMember(
    id:'family-1',name:'Adesina Akin',relationship:'Child',
    age:8,birthYear:1492,parentIds:const ['player-ruler'],
    traits:const ['Curious','Patient'],
   ),isTrue);
   expect(state.addDynastyMember(id:'family-1',name:'Duplicate',relationship:'Relative'),isFalse);
   expect(state.addDynastyMember(id:'family-2',name:'Unknown Parent',relationship:'Parent',parentIds:const ['missing-id']),isFalse);
   expect(state.dynastyMembers.last.parentIds,contains('player-ruler'));
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   expect(restored.dynastyMembers,hasLength(2));
   final child=restored.dynastyMembers.last;
   expect(child.name,'Adesina Akin');
   expect(child.age,8);
   expect(child.birthYear,1492);
   expect(child.parentIds,contains('player-ruler'));
   expect(child.traits,contains('Curious'));
   expect(restored.dynastyMembers.first.isHistoricalRecord,isFalse);
  });

  test('legacy campaign saves without dynasty data seed only the player ruler', () {
   final state=PhaseFiveState(playerName:'Ozolua',startingPolity:'Kingdom of Benin',playerRole:'Oba');
   final legacy=Map<String,dynamic>.from(state.toSaveData())..remove('dynastyMembers');
   final restored=PhaseFiveState.fromSaveData(legacy);
   expect(restored.dynastyMembers,hasLength(1));
   expect(restored.dynastyMembers.single.name,'Ozolua');
   expect(restored.dynastyMembers.single.culture,'edo');
  });

  test('stewardship campaign begins paused with clear objectives', () {
   final state=PhaseFiveState(enableStewardshipCampaign:true);
   expect(state.speed,0);
   expect(state.campaignOutcome,CampaignOutcome.active);
   expect(state.campaignObjectives.length,7);
   expect(state.daysRemaining,1095);
  });
  test('strategic projects spend treasury, improve the realm and consume time', () {
   final state=PhaseFiveState(enableStewardshipCampaign:true);
   final initialTreasury=state.treasury;
   final initialDay=state.day;
   expect(state.buildGranary(),isTrue);
   expect(state.granaryBuilt,isTrue);
   expect(state.developmentProjectsCompleted,1);
   expect(state.treasury,initialTreasury-65+state.empire.totalCoinYield*30);
   expect(state.food,greaterThan(90));
   expect(state.day,initialDay+30);
   expect(state.buildGranary(),isFalse);
  });
  test('autonomous court claim and provincial crisis require player decisions', () {
   final state=PhaseFiveState(enableStewardshipCampaign:true);
   state.advanceDays(29);
   expect(state.throneClaims,hasLength(1));
   expect(state.throneClaims.single.resolved,isFalse);
   expect(state.resolveThroneClaim('Adeyemi Akinyemi',recognise:true),isTrue);
   state.advanceDays(60);
   expect(state.provinceCrisisPending,isTrue);
   expect(state.resolveProvinceCrisis(recogniseLocalAuthority:true),isTrue);
   expect(state.provinceCrisisResolved,isTrue);
   expect(state.provinceCrisisPending,isFalse);
  });
  test('player can win the first Oyo stewardship campaign through decisions', () {
   final state=PhaseFiveState(enableStewardshipCampaign:true);
   state.advanceDays(29);
   expect(state.resolveThroneClaim('Adeyemi Akinyemi',recognise:true),isTrue);
   expect(state.buildGranary(),isTrue);
   expect(state.establishMarketCharter(),isTrue);
   expect(state.holdCouncilAssembly(),isTrue);
   expect(state.negotiateTradeAccord(),isTrue);
   expect(state.provinceCrisisPending,isTrue);
   expect(state.resolveProvinceCrisis(recogniseLocalAuthority:true),isTrue);
   expect(state.campaignOutcome,CampaignOutcome.victory);
   expect(state.completedObjectives,state.campaignObjectives.length);
  });
  test('neglecting food and provincial stability can end the campaign in defeat', () {
   final state=PhaseFiveState(enableStewardshipCampaign:true);
   state.advanceDays(30*30);
   expect(state.campaignOutcome,CampaignOutcome.defeat);
   expect(state.campaignOutcomeReason,isNotNull);
   expect(state.speed,0);
  });
  test('campaign save round-trip restores economy, objectives, people and pending events', () {
   final original=PhaseFiveState(playerName:'Akin',enableStewardshipCampaign:true);
   original.advanceDays(29);
   original.resolveThroneClaim('Adeyemi Akinyemi',recognise:true);
   original.buildGranary();
   original.people.first.stats.trust=91;
   original.empire.territories.first.publicSupport=83;
   original.record('Saved chronicle','A test event that must survive restoration.',NewsCategory.diplomacy);
   final restored=PhaseFiveState.fromSaveData(original.toSaveData());
   expect(restored.day,original.day);
   expect(restored.speed,0);
   expect(restored.playerName,'Akin');
   expect(restored.treasury,original.treasury);
   expect(restored.food,original.food);
   expect(restored.granaryBuilt,isTrue);
   expect(restored.developmentProjectsCompleted,1);
   expect(restored.campaignOutcome,original.campaignOutcome);
   expect(restored.people.first.stats.trust,91);
   expect(restored.empire.territories.first.publicSupport,83);
   expect(restored.throneClaims.single.resolved,isTrue);
   expect(restored.news.first.title,'Saved chronicle');
   expect(restored.campaignObjectives.length,7);
  });
  test('strategic war progresses through engagements and has a defined outcome', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   final war=state.wars.single;
   expect(war.isActive,isTrue);
   expect(war.progress,0);
   expect(state.resolveWarEngagement(0),isTrue);
   expect(war.progress,greaterThan(0));
   expect(state.day,31);
   expect(war.status,WarStatus.active);
   expect(state.resolveWarEngagement(0),isTrue);
   expect(state.resolveWarEngagement(0),isTrue);
   expect(war.status,WarStatus.attackerVictory);
   expect(war.isActive,isFalse);
   expect(state.news.any((entry)=>entry.title=='Campaign victory'),isTrue);
  });
  test('peace negotiation ends an active campaign and records a truce', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   expect(state.negotiatePeace(0,acceptTerms:true),isTrue);
   final war=state.wars.single;
   expect(war.status,WarStatus.negotiatedPeace);
   expect(war.truceSigned,isTrue);
   expect(war.isActive,isFalse);
   expect(state.empire.truces.any((truce)=>truce.appliesTo('Oyo polity','Neighbouring polity')),isTrue);
  });
  test('war resolution requires treasury and does not alter closed campaigns', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   state.treasury=0;
   expect(state.resolveWarEngagement(0),isFalse);
   expect(state.negotiatePeace(0,acceptTerms:true),isTrue);
   expect(state.resolveWarEngagement(0),isFalse);
  });
  test('war progress and outcome survive campaign save restoration', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   state.resolveWarEngagement(0);
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   expect(restored.wars.single.progress,state.wars.single.progress);
   expect(restored.wars.single.attackerStrength,state.wars.single.attackerStrength);
   expect(restored.wars.single.defenderStrength,state.wars.single.defenderStrength);
   expect(restored.wars.single.status,WarStatus.active);
   expect(restored.wars.single.startedDay,state.wars.single.startedDay);
  });
  test('independent courts maintain bilateral relations and form autonomous trade accords', () {
   final state=PhaseFiveState();
   expect(state.aiRealmRelations.length,state.aiRealms.length*(state.aiRealms.length-1)~/2);
   final first=state.aiRealms.first,second=state.aiRealms[1];
   final relation=state.aiRelation(first.id,second.id)!;
   relation.trust=78;
   relation.grievance=0;
   first.stability=80;
   second.stability=80;
   first.grievance=0;
   second.grievance=0;
   state.advanceDays(89);
   expect(relation.tradeUntilDay,greaterThan(state.day));
   expect(relation.lastAction,'Autonomous trade accord');
   expect(first.tradeLinks,greaterThan(0));
   expect(second.tradeLinks,greaterThan(0));
   expect(state.news.any((entry)=>entry.title=='Foreign courts establish trade'),isTrue);
  });
  test('bilateral AI relations survive save restoration', () {
   final state=PhaseFiveState();
   final relation=state.aiRelation('benin','songhai')!;
   relation.trust=91;
   relation.grievance=4;
   relation.tradeUntilDay=state.day+250;
   relation.lastAction='Autonomous trade accord';
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   final saved=restored.aiRelation('songhai','benin')!;
   expect(saved.trust,91);
   expect(saved.grievance,4);
   expect(saved.tradeUntilDay,state.day+250);
   expect(saved.lastAction,'Autonomous trade accord');
  });
  test('independent AI realms are seeded from atlas polities and exclude Oyo', () {
   final state=PhaseFiveState();
   expect(state.aiRealms.length,greaterThan(10));
   expect(state.aiRealms.any((realm)=>realm.id=='oyo'),isFalse);
   expect(state.aiRealms.every((realm)=>realm.treasury>0&&realm.stability>=0&&realm.stability<=100),isTrue);
  });
  test('independent rulers make autonomous monthly policy decisions', () {
   final state=PhaseFiveState();
   final realm=state.aiRealms.first;
   final beforeTreasury=realm.treasury;
   final beforeDay=realm.lastDecisionDay;
   state.advanceDays(28);
   expect(realm.lastDecisionDay,beforeDay);
   state.advanceDay();
   expect(realm.lastDecisionDay,30);
   expect(realm.treasury,greaterThanOrEqualTo(0));
   expect(realm.stability,inInclusiveRange(0,100));
   expect(realm.treasury,isNot(beforeTreasury));
  });
  test('independent AI realm state survives campaign save restoration', () {
   final state=PhaseFiveState();
   state.advanceDays(30);
   final before=state.aiRealms.first;
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   final after=restored.aiRealms.first;
   expect(after.id,before.id);
   expect(after.treasury,before.treasury);
   expect(after.stability,before.stability);
   expect(after.lastAction,before.lastAction);
   expect(after.lastDecisionDay,before.lastDecisionDay);
  });
  test('selected starting polity is not seeded as its own independent rival', () {
   final state=PhaseFiveState(startingPolity:'Songhai Empire');
   expect(state.aiRealms.any((realm)=>realm.id=='songhai'),isFalse);
   expect(state.aiRealms.any((realm)=>realm.id=='oyo'),isTrue);
  });
  test('diplomatic delegation improves trust and reduces grievance', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.playerTrust=40;
   realm.playerGrievance=20;
   final before=state.treasury;
   expect(state.improveAiRelations('benin'),isTrue);
   expect(state.treasury,before-20);
   expect(realm.playerTrust,52);
   expect(realm.playerGrievance,12);
   expect(state.improveAiRelations('unknown-realm'),isFalse);
  });
  test('trade treaty requires trust and has a one-year duration', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.playerTrust=44;
   expect(state.proposeAiTradeTreaty('benin'),isFalse);
   realm.playerTrust=50;
   expect(state.proposeAiTradeTreaty('benin'),isTrue);
   expect(realm.tradeTreatyUntilDay,state.day+365);
   expect(state.activeTradeAgreements,1);
   expect(state.proposeAiTradeTreaty('benin'),isFalse);
  });
  test('non-aggression pact requires strong relations and persists', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.playerTrust=60;
   realm.playerGrievance=10;
   expect(state.offerAiNonAggressionPact('benin'),isTrue);
   expect(realm.nonAggressionUntilDay,state.day+180);
   expect(state.activeMilitaryPacts,1);
   expect(state.offerAiNonAggressionPact('songhai'),isFalse);
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   final savedRealm=restored.aiRealmById('benin')!;
   expect(savedRealm.playerTrust,64);
   expect(savedRealm.nonAggressionUntilDay,state.day+180);
  });
  test('independent court can initiate a trade proposal and player can accept it', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.stability=80;
   realm.playerTrust=80;
   realm.tradeLinks=0;
   state.advanceDays(29);
   expect(realm.pendingDiplomaticOffer,'trade');
   expect(realm.pendingOfferExpiresDay,120);
   expect(state.news.any((entry)=>entry.title=='Foreign trade proposal'),isTrue);
   expect(state.respondToAiOffer('benin',accept:true),isTrue);
   expect(realm.pendingDiplomaticOffer,'');
   expect(realm.tradeTreatyUntilDay,state.day+365);
   expect(state.activeTradeAgreements,1);
  });
  test('incoming AI diplomatic proposals persist and can be declined', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.stability=80;
   realm.playerTrust=80;
   realm.tradeLinks=0;
   state.advanceDays(29);
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   final savedRealm=restored.aiRealmById('benin')!;
   expect(savedRealm.pendingDiplomaticOffer,'trade');
   expect(savedRealm.pendingOfferExpiresDay,120);
   final trust=savedRealm.playerTrust;
   final grievance=savedRealm.playerGrievance;
   expect(restored.respondToAiOffer('benin',accept:false),isTrue);
   expect(savedRealm.playerTrust,trust-3);
   expect(savedRealm.playerGrievance,grievance+5);
   expect(savedRealm.pendingDiplomaticOffer,'');
  });
  test('expired bilateral treaties release diplomatic slots', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.playerTrust=70;
   expect(state.proposeAiTradeTreaty('benin'),isTrue);
   realm.playerTrust=80;
   expect(state.offerAiNonAggressionPact('benin'),isTrue);
   state.advanceDays(390);
   expect(realm.tradeTreatyUntilDay,0);
   expect(realm.nonAggressionUntilDay,0);
   expect(state.activeTradeAgreements,0);
   expect(state.activeMilitaryPacts,0);
  });
  test('foreign courts penalise prolonged instability and remember assessments', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.playerTrust=50;
   realm.playerGrievance=0;
   state.stability=30;
   state.advanceDays(89);
   expect(realm.playerTrust,47);
   expect(realm.playerGrievance,6);
   expect(realm.lastAssessmentDay,90);
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   expect(restored.aiRealmById('benin')!.lastAssessmentDay,90);
   expect(restored.aiRealmById('benin')!.playerGrievance,6);
  });
  test('foreign confidence improves when stability and public support recover', () {
   final state=PhaseFiveState();
   final realm=state.aiRealmById('benin')!;
   realm.playerTrust=60;
   realm.playerGrievance=10;
   state.stability=80;
   for(final territory in state.empire.territories){territory.publicSupport=80;}
   state.advanceDays(89);
   expect(realm.playerTrust,greaterThan(60));
   expect(realm.playerGrievance,lessThan(10));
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

  test('war declaration requires an approved claim and strains relations with the opponent', () {
   final state=PhaseFiveState();
   final opponent=state.aiRealmById('benin')!;
   final initialTreasury=state.treasury;
   final claim=state.filePoliticalClaim(target:'Benin City',opponentRealm:'benin',scope:ClaimScope.city,basis:'Contested city jurisdiction');
   expect(claim,isNotNull);
   expect(state.wars,isEmpty);
   expect(state.launchClaimedCampaign(claim!.id),isFalse);
   expect(state.holdPoliticalMeeting(claim.id),isTrue);
   expect(state.resolvePoliticalClaim(claim.id,accepted:true),isTrue);
   expect(state.launchClaimedCampaign(claim.id),isTrue);
   expect(state.wars.single.claimId,claim.id);
   expect(state.wars.single.justification,'Contested city jurisdiction');
   expect(state.treasury,initialTreasury-50);
   expect(opponent.playerGrievance,greaterThan(0));
   expect(state.launchClaimedCampaign(claim.id),isFalse);
  });
  test('war engagements consume supply, affect morale and record strategic phases', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   final war=state.wars.single;
   final initialSupply=war.supply;
   final initialMorale=war.morale;
   expect(state.resolveWarEngagement(0),isTrue);
   expect(war.engagements,1);
   expect(war.supply,lessThan(initialSupply));
   expect(war.morale,isNot(initialMorale));
   expect(war.progress,greaterThan(0));
  });
  test('peace terms require battlefield leverage and record the chosen settlement', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   expect(state.negotiatePeaceWithTerms(0,settlement:PeaceSettlement.reparations),isFalse);
   expect(state.resolveWarEngagement(0),isTrue);
   final before=state.treasury;
   expect(state.negotiatePeaceWithTerms(0,settlement:PeaceSettlement.reparations),isTrue);
   final war=state.wars.single;
   expect(war.status,WarStatus.negotiatedPeace);
   expect(war.settlement,'Reparations agreed');
   expect(state.treasury,before+45);
   expect(state.empire.truces.any((truce)=>truce.appliesTo('Oyo polity','Neighbouring polity')),isTrue);
  });
  test('war logistics and settlement survive save restoration', () {
   final state=PhaseFiveState();
   state.startCampaign(historicalStates1500.first);
   state.resolveWarEngagement(0);
   final war=state.wars.single;
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   final saved=restored.wars.single;
   expect(saved.supply,war.supply);
   expect(saved.morale,war.morale);
   expect(saved.warSupport,war.warSupport);
   expect(saved.engagements,1);
   expect(saved.justification,war.justification);
   expect(saved.settlement,war.settlement);
  });
  test('Benin campaign starts with its own ruler, court, city economy and objectives', () {
   final state=PhaseFiveState(playerName:'Ozolua',startingPolity:'Kingdom of Benin',playerRole:'Oba',enableStewardshipCampaign:true);
   expect(state.isBeninCampaign,isTrue);
   expect(state.people.first.name,'Ozolua');
   expect(state.people.first.role,contains('Oba of Benin'));
   expect(state.people.length,4);
   expect(state.people.skip(1).every((p)=>p.biography.contains('procedurally generated')),isTrue);
   expect(state.empire.territories.map((t)=>t.id),contains('benin-city-core'));
   expect(state.empire.territories.any((t)=>t.id=='oyo-capital'),isFalse);
   expect(state.empire.religions.firstWhere((r)=>r.id=='edo-traditions').followers,greaterThan(0));
   expect(state.empire.religions.firstWhere((r)=>r.id=='yoruba-traditions').followers,0);
   expect(state.empire.cityLeaderboard.any((c)=>c.city=='Benin City'),isTrue);
   expect(state.empire.cityLeaderboard.any((c)=>c.city=='Oyo-Ile region'),isFalse);
   expect(state.campaignObjectives.map((o)=>o.id),containsAll(['benin-guild','benin-craft','benin-trade','benin-charter','benin-court']));
   expect(state.campaignObjectives.any((o)=>o.id=='province'),isFalse);
   expect(state.campaignDeadlineDay,1461);
   expect(state.aiRealms.any((r)=>r.id=='benin'),isFalse);
  });
  test('Benin court decision, guild compact and craft commissions have costs and consequences', () {
   final state=PhaseFiveState(playerName:'Ozolua',startingPolity:'Kingdom of Benin',playerRole:'Oba',enableStewardshipCampaign:true);
   for(var i=0;i<120;i++){state.advanceDay();}
   expect(state.beninCourtQuestionPending,isTrue);
   final courtBefore=state.treasury;
   expect(state.holdBeninCourtAudience(),isTrue);
   expect(state.treasury,courtBefore-20);
   expect(state.holdBeninCourtAudience(),isFalse);
   for(var i=0;i<105;i++){state.advanceDay();}
   expect(state.holdBeninCourtAudience(),isTrue);
   expect(state.resolveBeninCourtQuestion(recogniseGuildVoice:true),isTrue);
   expect(state.beninCourtQuestionResolved,isTrue);
   final before=state.treasury;
   expect(state.establishBeninGuildCompact(),isTrue);
   expect(state.treasury,before-70+state.empire.totalCoinYield*30+12);
   expect(state.commissionBeninCraftwork(),isTrue);
   expect(state.commissionBeninCraftwork(),isTrue);
   expect(state.commissionBeninCraftwork(),isFalse);
   expect(state.beninCraftCommissionsCompleted,2);
   expect(state.beninGuildCompactEstablished,isTrue);
   expect(state.beninTradeCharterEstablished,isFalse);
   expect(state.secureBeninTradeTreaty(),isTrue);
   expect(state.beninTradeTreatySecured,isTrue);
   expect(state.aiRealmById('portugal')!.tradeTreatyUntilDay,state.day+365);
  });
  test('Benin campaign state survives save and restore without changing Oyo campaign rules', () {
   final benin=PhaseFiveState(playerName:'Ozolua',startingPolity:'Kingdom of Benin',playerRole:'Oba',enableStewardshipCampaign:true);
   benin.beninGuildCompactEstablished=true;benin.beninCraftCommissionsCompleted=1;benin.beninCourtQuestionResolved=true;benin.beninTradeCharterEstablished=true;benin.beninTradeTreatySecured=true;benin.beninLastAudienceDay=120;
   final restored=PhaseFiveState.fromSaveData(benin.toSaveData());
   expect(restored.isBeninCampaign,isTrue);
   expect(restored.beninGuildCompactEstablished,isTrue);
   expect(restored.beninCraftCommissionsCompleted,1);
   expect(restored.beninCourtQuestionResolved,isTrue);
   expect(restored.beninTradeCharterEstablished,isTrue);
   expect(restored.beninTradeTreatySecured,isTrue);
   expect(restored.beninLastAudienceDay,120);
   final oyo=PhaseFiveState(enableStewardshipCampaign:true);
   expect(oyo.isBeninCampaign,isFalse);
   expect(oyo.campaignDeadlineDay,1096);
   expect(oyo.campaignObjectives.map((o)=>o.id),contains('province'));
   expect(oyo.campaignObjectives.map((o)=>o.id),isNot(contains('benin-guild')));
  });

  test('ambitious foreign courts can develop rivalry and war without forced grievance values', () {
   final state=PhaseFiveState();
   final first=state.aiRealms[0],second=state.aiRealms[1];
   for(final realm in state.aiRealms){realm.ambition=20;}
   first.ambition=85;second.ambition=85;
   first.stability=80;second.stability=80;
   first.treasury=180;second.treasury=180;
   final relation=state.aiRelation(first.id,second.id)!;
   relation.trust=50;relation.grievance=0;
   state.advanceDays(1260);
   expect(relation.grievance,greaterThanOrEqualTo(68));
   expect(relation.trust,lessThanOrEqualTo(22));
   expect(state.aiWars.any((war)=>war.isActive&&
    ((war.attacker==first.id&&war.defender==second.id)||
     (war.attacker==second.id&&war.defender==first.id))),isTrue);
  });
  test('rival AI courts autonomously escalate a political dispute into war', () {
   final state=PhaseFiveState();
   final first=state.aiRealms[0],second=state.aiRealms[1];
   final relation=state.aiRelation(first.id,second.id)!;
   first.stability=50;second.stability=50;
   first.grievance=90;second.grievance=90;
   first.ambition=85;second.ambition=85;
   first.treasury=120;second.treasury=120;
   relation.trust=10;relation.grievance=80;
   state.advanceDays(90);
   expect(state.aiWars,hasLength(1));
   final war=state.aiWars.single;
   expect(war.isActive,isTrue);
   expect(war.dispute,isNotEmpty);
   expect(war.startedDay,90);
   expect(state.news.any((entry)=>entry.title=='Foreign war begins'),isTrue);
   expect(state.aiRealms.map((realm)=>realm.id),contains(war.attacker));
   expect(state.aiRealms.map((realm)=>realm.id),contains(war.defender));
   expect(war.attacker, isNot('oyo'));
   expect(war.defender, isNot('oyo'));
  });
  test('AI courts respect non-aggression pacts and do not create duplicate wars', () {
   final state=PhaseFiveState();
   final first=state.aiRealms[0],second=state.aiRealms[1];
   final relation=state.aiRelation(first.id,second.id)!;
   first.stability=50;second.stability=50;
   first.grievance=90;second.grievance=90;
   first.ambition=85;second.ambition=85;
   relation.trust=10;relation.grievance=80;
   relation.nonAggressionUntilDay=state.day+365;
   state.advanceDays(90);
   expect(state.aiWars,isEmpty);
   relation.nonAggressionUntilDay=0;
   state.advanceDays(90);
   expect(state.aiWars.where((war)=>war.isActive),hasLength(1));
   state.advanceDays(90);
   expect(state.aiWars.where((war)=>war.isActive),hasLength(1));
  });
  test('AI wars progress without player input and end through autonomous peace talks', () {
   final state=PhaseFiveState();
   final first=state.aiRealms[0],second=state.aiRealms[1];
   final relation=state.aiRelation(first.id,second.id)!;
   first.stability=50;second.stability=50;
   first.grievance=90;second.grievance=90;
   first.ambition=85;second.ambition=85;
   first.treasury=120;second.treasury=120;
   relation.trust=10;relation.grievance=80;
   state.advanceDays(90);
   final war=state.aiWars.single;
   war.phaseCount=3;
   war.attackerExhaustion=30;
   war.defenderExhaustion=30;
   final attackerBefore=first.treasury,defenderBefore=second.treasury;
   state.advanceDays(30);
   expect(war.phaseCount,4);
   expect(war.status,AiWarStatus.negotiatedPeace);
   expect(war.isActive,isFalse);
   expect(war.truceUntilDay,greaterThan(state.day));
   expect(relation.nonAggressionUntilDay,war.truceUntilDay);
   expect(relation.lastAction,'Autonomous peace negotiated');
   expect(first.treasury,isNot(attackerBefore));
   expect(second.treasury,isNot(defenderBefore));
   expect(state.news.any((entry)=>entry.title=='Foreign courts negotiate peace'),isTrue);
  });
  test('AI peace reparations are paid by the losing court', () {
   final state=PhaseFiveState();
   final first=state.aiRealms[0],second=state.aiRealms[1];
   final relation=state.aiRelation(first.id,second.id)!;
   first.stability=50;second.stability=50;
   first.grievance=90;second.grievance=90;
   first.ambition=85;second.ambition=85;
   first.treasury=120;second.treasury=120;
   relation.trust=10;relation.grievance=80;
   state.advanceDays(90);
   final war=state.aiWars.single;
   final attacker=state.aiRealmById(war.attacker)!;
   final defender=state.aiRealmById(war.defender)!;
   war.phaseCount=3;war.attackerExhaustion=30;war.defenderExhaustion=30;
   war.progress=70;
   attacker.military=50;defender.military=50;
   attacker.treasury=120;defender.treasury=120;
   state.advanceDays(30);
   expect(war.status,AiWarStatus.negotiatedPeace);
   expect(war.settlement,contains('Reparations'));
   expect(attacker.treasury,greaterThan(120));
   expect(defender.treasury,lessThan(100));
  });
  test('active and concluded AI wars survive campaign save restoration', () {
   final state=PhaseFiveState();
   final first=state.aiRealms[0],second=state.aiRealms[1];
   final relation=state.aiRelation(first.id,second.id)!;
   first.stability=50;second.stability=50;
   first.grievance=90;second.grievance=90;
   first.ambition=85;second.ambition=85;
   relation.trust=10;relation.grievance=80;
   state.advanceDays(90);
   final activeSave=PhaseFiveState.fromSaveData(state.toSaveData());
   expect(activeSave.aiWars.single.isActive,isTrue);
   expect(activeSave.aiWars.single.dispute,state.aiWars.single.dispute);
   final war=state.aiWars.single;
   war.phaseCount=3;war.attackerExhaustion=30;war.defenderExhaustion=30;
   state.advanceDays(30);
   final restored=PhaseFiveState.fromSaveData(state.toSaveData());
   expect(restored.aiWars.single.status,AiWarStatus.negotiatedPeace);
   expect(restored.aiWars.single.settlement,war.settlement);
   expect(restored.aiRelation(first.id,second.id)!.nonAggressionUntilDay,war.truceUntilDay);
  });
 });
}

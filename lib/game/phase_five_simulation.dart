import 'empire_systems.dart';
import 'data/world_name_registry.dart';

enum PoliticalRank { emperor, king, noble, commander, official, subject }
enum CampaignOutcome { active, victory, defeat }

class CampaignObjective {
 const CampaignObjective({required this.id,required this.title,required this.description,required this.progress,required this.target,required this.completed});
 final String id,title,description;
 final int progress,target;
 final bool completed;
}
enum NewsCategory { politics, diplomacy, family, war, economy, intrigue }

class CharacterStats {
  CharacterStats({this.trust=50,this.respect=50,this.loyalty=50,this.influence=20,this.ambition=35,this.intrigue=20,this.detection=20,this.legitimacy=20,this.intelligence=40,this.grievance=0});
  int trust, respect, loyalty, influence, ambition, intrigue, detection, legitimacy, intelligence, grievance;
}

class HistoricalState {
  const HistoricalState({required this.id,required this.name,required this.region,required this.capital,required this.rulerTitle,required this.yearNote,required this.lat,required this.lon});
  final String id,name,region,capital,rulerTitle,yearNote;
  final double lat,lon;
}

// Locator points are illustrative map labels, not claims about exact borders.
const historicalStates1500 = <HistoricalState>[
 HistoricalState(id:'oyo',name:'Oyo polity',region:'West Africa',capital:'Old Oyo region',rulerTitle:'Alaafin',yearNote:'Historical scope requires period-specific verification',lat:8.99,lon:3.93),
 HistoricalState(id:'ile-ife',name:'Ilé-Ifẹ̀',region:'Central Yorubaland',capital:'Ilé-Ifẹ̀',rulerTitle:'Ooni',yearNote:'Major regional sacred and political centre; period ruler not asserted',lat:7.49,lon:4.56),
 HistoricalState(id:'songhai',name:'Songhai Empire',region:'West Africa',capital:'Gao',rulerTitle:'Askia',yearNote:'1500-era polity; boundaries are approximate',lat:16.27,lon:-0.04),
 HistoricalState(id:'benin',name:'Kingdom of Benin',region:'West Africa',capital:'Benin City',rulerTitle:'Oba',yearNote:'1500-era polity; boundaries are approximate',lat:6.34,lon:5.62),
 HistoricalState(id:'ethiopia',name:'Ethiopian Empire',region:'East Africa',capital:'Highland royal centres',rulerTitle:'Negusa Nagast',yearNote:'Royal centres shifted over time',lat:9.03,lon:38.74),
 HistoricalState(id:'kongo',name:'Kingdom of Kongo',region:'Central Africa',capital:'Mbanza Kongo',rulerTitle:'Manikongo',yearNote:'1500-era polity; boundaries are approximate',lat:-6.27,lon:14.24),
 HistoricalState(id:'ottoman',name:'Ottoman Empire',region:'West Asia & Europe',capital:'Constantinople',rulerTitle:'Sultan',yearNote:'1500-era polity; boundaries are approximate',lat:41.01,lon:28.97),
 HistoricalState(id:'ming',name:'Ming dynasty',region:'East Asia',capital:'Beijing',rulerTitle:'Emperor',yearNote:'Imperial dynasty in 1500',lat:39.90,lon:116.40),
 HistoricalState(id:'vijayanagara',name:'Vijayanagara Empire',region:'South Asia',capital:'Vijayanagara',rulerTitle:'Maharaya',yearNote:'1500-era polity; boundaries are approximate',lat:15.34,lon:76.46),
 HistoricalState(id:'ayutthaya',name:'Ayutthaya Kingdom',region:'Southeast Asia',capital:'Ayutthaya',rulerTitle:'King',yearNote:'1500-era polity',lat:14.35,lon:100.57),
 HistoricalState(id:'aztec',name:'Aztec Triple Alliance',region:'Mesoamerica',capital:'Tenochtitlan',rulerTitle:'Huey Tlatoani',yearNote:'1500-era polity; conquest-era transition follows',lat:19.43,lon:-99.13),
 HistoricalState(id:'inca',name:'Inca Empire',region:'Andes',capital:'Cusco',rulerTitle:'Sapa Inca',yearNote:'1500-era polity; succession and expansion context matters',lat:-13.52,lon:-71.97),
 HistoricalState(id:'spain',name:'Spanish Monarchy',region:'Europe',capital:'Valladolid / royal court',rulerTitle:'Monarch',yearNote:'Composite monarchy; court locations varied',lat:41.65,lon:-4.72),
 HistoricalState(id:'france',name:'Kingdom of France',region:'Western Europe',capital:'Paris',rulerTitle:'King',yearNote:'1500-era monarchy; locator only, no exact border claim',lat:48.86,lon:2.35),
 HistoricalState(id:'england',name:'Kingdom of England',region:'Western Europe',capital:'London',rulerTitle:'King',yearNote:'1500-era monarchy; locator only',lat:51.51,lon:-0.12),
 HistoricalState(id:'portugal',name:'Kingdom of Portugal',region:'Western Europe',capital:'Lisbon',rulerTitle:'King',yearNote:'Maritime expansion era; locator only',lat:38.72,lon:-9.14),
 HistoricalState(id:'muscovy',name:'Grand Duchy of Moscow',region:'Eastern Europe',capital:'Moscow',rulerTitle:'Grand Prince',yearNote:'Muscovite state in 1500; locator only',lat:55.75,lon:37.62),
 HistoricalState(id:'venice',name:'Republic of Venice',region:'Southern Europe',capital:'Venice',rulerTitle:'Doge',yearNote:'Maritime republic; locator only',lat:45.44,lon:12.32),
 HistoricalState(id:'mamluk',name:'Mamluk Sultanate',region:'Arab world · Northeast Africa',capital:'Cairo',rulerTitle:'Sultan',yearNote:'Sultanate in 1500; locator only',lat:30.04,lon:31.24),
 HistoricalState(id:'hafsid',name:'Hafsid Sultanate',region:'North Africa',capital:'Tunis',rulerTitle:'Sultan',yearNote:'North African sultanate; locator only',lat:36.81,lon:10.18),
 HistoricalState(id:'wattasid',name:'Wattasid Sultanate',region:'Northwest Africa',capital:'Fez',rulerTitle:'Sultan',yearNote:'Moroccan dynasty in 1500; locator only',lat:34.03,lon:-5.00),
 HistoricalState(id:'bornu',name:'Bornu Empire',region:'Central Sahel',capital:'Ngazargamu region',rulerTitle:'Mai',yearNote:'Kanem-Bornu successor state; centre approximate',lat:13.20,lon:14.22),
 HistoricalState(id:'mutapa',name:'Kingdom of Mutapa',region:'Southern Africa',capital:'Zambezi plateau region',rulerTitle:'Mwene Mutapa',yearNote:'Shona kingdom; centre approximate',lat:-16.10,lon:31.20),
 HistoricalState(id:'gujarat',name:'Gujarat Sultanate',region:'South Asia',capital:'Ahmedabad',rulerTitle:'Sultan',yearNote:'1500-era sultanate; locator only',lat:23.02,lon:72.57),
 HistoricalState(id:'bengal',name:'Bengal Sultanate',region:'South Asia',capital:'Gaur',rulerTitle:'Sultan',yearNote:'1500-era sultanate; capital area approximate',lat:24.87,lon:88.13),
 HistoricalState(id:'joseon',name:'Joseon Kingdom',region:'East Asia',capital:'Hanseong (Seoul)',rulerTitle:'King',yearNote:'Korean dynasty in 1500; locator only',lat:37.57,lon:126.98),
 HistoricalState(id:'ashikaga',name:'Ashikaga Shogunate',region:'East Asia · Japan',capital:'Kyoto',rulerTitle:'Shogun',yearNote:'Japan was politically fragmented in the Sengoku period; not a unified territorial state',lat:35.01,lon:135.77),
 HistoricalState(id:'malacca',name:'Malacca Sultanate',region:'Southeast Asia',capital:'Malacca',rulerTitle:'Sultan',yearNote:'Sultanate in 1500; locator only',lat:2.19,lon:102.25),
 HistoricalState(id:'tarascan',name:'Purépecha (Tarascan) State',region:'Mesoamerica',capital:'Tzintzuntzan',rulerTitle:'Cazonci',yearNote:'Independent state in western Mexico; locator only',lat:19.63,lon:-101.57),
 HistoricalState(id:'haudenosaunee',name:'Haudenosaunee Confederacy',region:'North America',capital:'Northeastern Woodlands',rulerTitle:'Council of nations',yearNote:'Confederacy formation dates are debated; broad regional locator only',lat:43.00,lon:-76.00),
 HistoricalState(id:'kiche',name:'K’iche’ Kingdom',region:'Mesoamerica',capital:'Q’umarkaj',rulerTitle:'Ajaw',yearNote:'Maya kingdom in the Guatemalan highlands; locator only',lat:15.03,lon:-91.15),
];

class WorldPerson {
 WorldPerson({
  required this.name,
  required this.role,
  required this.rank,
  CharacterStats? stats,
  this.culture='yoruba',
  this.origin='Oyo polity',
  this.age=30,
  this.birthYear=1470,
  this.biography='A member of the wider political community whose influence and responsibilities may change over time.',
  List<String>? traits,
 }) : stats=stats??CharacterStats(), traits=traits??const ['Courtly experience','Local connections'];
 final String name,role,culture,origin,biography;
 final PoliticalRank rank;
 final CharacterStats stats;
 final int age,birthYear;
 final List<String> traits;
 bool removedFromCourt=false;
}
/// Persistent family data. Labels remain campaign-specific: no universal
/// household or inheritance model is imposed on every historical society.
class DynastyMember {
 DynastyMember({
  required this.id, required this.name, required this.relationship,
  required this.culture, required this.origin, this.age, this.birthYear,
  this.biography='A member of the ruler’s recorded household or family.',
  List<String>? traits, List<String>? parentIds, List<String>? spouseIds,
  this.isAlive=true, this.isDesignatedHeir=false, this.isHistoricalRecord=false,
 }) : traits=traits??const <String>[],
      parentIds=parentIds??<String>[],
      spouseIds=spouseIds??<String>[];
 final String id,name,relationship,culture,origin,biography;
 final int? age,birthYear;
 final List<String> traits,parentIds,spouseIds;
 bool isAlive,isDesignatedHeir;
 /// True only for a sourced historical person; generated campaign characters default false.
 final bool isHistoricalRecord;
}

enum WarStatus { active, attackerVictory, defenderVictory, negotiatedPeace }
enum PeaceSettlement { statusQuo, reparations, territorialConcession }

class WarCampaign {
 WarCampaign({required this.attacker,required this.defender,required this.city,required this.lat,required this.lon,this.startedDay=1,this.progress=0,this.attackerStrength=50,this.defenderStrength=50,this.warExhaustion=0,this.status=WarStatus.active,this.truceSigned=false,this.supply=70,this.morale=65,this.warSupport=60,this.justification='Approved political claim',this.claimId,this.engagements=0,this.settlement='Unresolved'});
 final String attacker,defender,city,justification;
 final String? claimId;
 final double lat,lon;
 final int startedDay;
 int progress,attackerStrength,defenderStrength,warExhaustion,supply,morale,warSupport,engagements;
 String settlement;
 WarStatus status;
 bool truceSigned;
 bool get isActive=>status==WarStatus.active&&!truceSigned;
}
class CovertPlotRecord {
 CovertPlotRecord({required this.id,required this.targetName,required this.startedDay});
 final String id,targetName; final int startedDay; String? agentName; bool resolved=false,succeeded=false,sponsorExposed=false;
}

class InternalConflictRecord {
 InternalConflictRecord({required this.ruler,required this.challenger,required this.day});
 final String ruler,challenger; final int day; bool resolved=false;
}

class ThroneClaim {
 ThroneClaim({required this.claimant,required this.basis,required this.support});
 final String claimant,basis; final int support; bool resolved=false;
}

class WorldNews {
 WorldNews(this.day,this.title,this.detail,this.category);
 final int day; final String title,detail; final NewsCategory category;
}
enum AiPolicyAction { invest, negotiate, consolidate, recover }

class AiRealmRelation {
 AiRealmRelation({required this.firstRealm,required this.secondRealm,this.trust=50,this.grievance=0,this.tradeUntilDay=0,this.nonAggressionUntilDay=0,this.lastDecisionDay=1,this.lastAction='Unformed relationship'});
 final String firstRealm,secondRealm;
 int trust,grievance,tradeUntilDay,nonAggressionUntilDay,lastDecisionDay;
 String lastAction;
 bool connects(String a,String b)=>(firstRealm==a&&secondRealm==b)||(firstRealm==b&&secondRealm==a);
}
enum AiWarStatus { active, attackerVictory, defenderVictory, negotiatedPeace }

class AiWarRecord {
 AiWarRecord({
  required this.id, required this.attacker, required this.defender,
  required this.dispute, required this.startedDay,
  this.lastPhaseDay=0, this.phaseCount=0, this.progress=50,
  this.attackerSupply=75, this.defenderSupply=75,
  this.attackerMorale=65, this.defenderMorale=65,
  this.attackerSupport=65, this.defenderSupport=65,
  this.attackerExhaustion=0, this.defenderExhaustion=0,
  this.status=AiWarStatus.active, this.settlement='Unresolved',
  this.truceUntilDay=0,
 });
 final String id,attacker,defender,dispute;
 final int startedDay;
 int lastPhaseDay,phaseCount,progress;
 int attackerSupply,defenderSupply,attackerMorale,defenderMorale;
 int attackerSupport,defenderSupport,attackerExhaustion,defenderExhaustion;
 AiWarStatus status;
 String settlement;
 int truceUntilDay;
 bool get isActive=>status==AiWarStatus.active;
}

class AiRealmState {
 AiRealmState({required this.id,required this.name,required this.region,required this.capital,required this.ruler,required this.rulerTitle,required this.treasury,required this.stability,required this.food,required this.military,required this.ambition,this.lastAction=AiPolicyAction.consolidate,this.tradeLinks=0,this.grievance=0,this.lastDecisionDay=1,this.playerTrust=50,this.playerGrievance=0,this.tradeTreatyUntilDay=0,this.nonAggressionUntilDay=0,this.pendingDiplomaticOffer='',this.pendingOfferExpiresDay=0,this.lastDiplomaticInitiativeDay=0,this.lastAssessmentDay=0});
 final String id,name,region,capital,ruler,rulerTitle;
 int treasury,stability,food,military,ambition,tradeLinks,grievance,lastDecisionDay;
 int playerTrust,playerGrievance,tradeTreatyUntilDay,nonAggressionUntilDay;
 String pendingDiplomaticOffer;
 int pendingOfferExpiresDay,lastDiplomaticInitiativeDay,lastAssessmentDay;
 AiPolicyAction lastAction;
 bool get isStable=>stability>=60&&grievance<40;
}

List<AiRealmState> createInitialAiRealms(String playerRealm)=>historicalStates1500.where((state){final selected=playerRealm.trim().toLowerCase();return state.id!=selected&&state.name.toLowerCase()!=selected&&!(selected=='oyo polity'&&state.id=='oyo')&&!(selected.contains('benin')&&state.id=='benin')&&state.id!='haudenosaunee';}).map((state){final seed=state.id.codeUnits.fold<int>(0,(sum,unit)=>sum+unit);return AiRealmState(id:state.id,name:state.name,region:state.region,capital:state.capital,ruler:'${state.rulerTitle} of ${state.name}',rulerTitle:state.rulerTitle,treasury:90+seed%90,stability:45+seed%35,food:45+seed%50,military:35+seed%50,ambition:35+seed%60);}).toList();

class PhaseFiveState {
 PhaseFiveState({this.day=1,this.speed=0,this.lawsLastReviewedDay=1,this.playerName='New Ruler',this.startingPolity='Oyo polity',this.playerRole='Ruler',this.playerBackground='Administrative household',this.playerAmbition='Earn trust through service',this.enableStewardshipCampaign=false}) : empire=EmpireSystems(playerRealm:startingPolity,playerRole:playerRole,playerName:playerName) { aiRealms.addAll(createInitialAiRealms(startingPolity)); _seedAiRealmRelations(); if(isBeninCampaign){_configureBeninStart();} _seedPlayerDynasty(); _applyStartingBackground(); }
 int day,speed,lawsLastReviewedDay;
 final String playerName,startingPolity,playerRole,playerBackground,playerAmbition;
 final bool enableStewardshipCampaign;
 final EmpireSystems empire;
 final List<AiRealmState> aiRealms=[];
 final List<AiRealmRelation> aiRealmRelations=[];
 int get activeAiTradeLinks=>aiRealmRelations.where((r)=>r.tradeUntilDay>day).length;
 int get activeAiNonAggressionPacts=>aiRealmRelations.where((r)=>r.nonAggressionUntilDay>day).length;
 int get activeAiWars=>aiWars.where((war)=>war.isActive).length;
 final List<AiWarRecord> aiWars=[];
 int get stableAiRealms=>aiRealms.where((realm)=>realm.isStable).length;
 int activeTradeAgreements=0,activeMilitaryPacts=0;
 int treasury=120,food=90,knowledge=12,stability=68;
 int get campaignDeadlineDay=>isBeninCampaign?1461:1096;
 bool get isBeninCampaign=>startingPolity.toLowerCase().contains('benin');
 int beninCraftCommissionsCompleted=0;
 bool beninGuildCompactEstablished=false,beninTradeCharterEstablished=false,beninTradeTreatySecured=false,beninCourtQuestionPending=false,beninCourtQuestionResolved=false;
 int beninCourtConfidence=58;
 int beninLastAudienceDay=-1000;

 CampaignOutcome campaignOutcome=CampaignOutcome.active;
 String? campaignOutcomeReason;
 int developmentProjectsCompleted=0,foodProductionBonus=2,starvationMonths=0;
 bool granaryBuilt=false,marketCharterEstablished=false,roadNetworkBuilt=false;
 bool provinceCrisisPending=false,provinceCrisisResolved=false,publicFestivalHeld=false;
 int get daysRemaining=>(campaignDeadlineDay-day).clamp(0,campaignDeadlineDay);
 int get completedObjectives=>campaignObjectives.where((o)=>o.completed).length;
 List<CampaignObjective> get campaignObjectives=>isBeninCampaign?[
  CampaignObjective(id:'benin-court',title:'Secure the royal court',description:'Resolve the court confidence question and maintain its support',progress:beninCourtQuestionResolved?1:0,target:1,completed:beninCourtQuestionResolved),
  CampaignObjective(id:'benin-guild',title:'Formalise the craft guild compact',description:'Establish a working compact with specialist palace and city guilds',progress:beninGuildCompactEstablished?1:0,target:1,completed:beninGuildCompactEstablished),
  CampaignObjective(id:'benin-craft',title:'Patronise royal craft production',description:'Complete two royal craft commissions',progress:beninCraftCommissionsCompleted.clamp(0,2),target:2,completed:beninCraftCommissionsCompleted>=2),
  CampaignObjective(id:'benin-trade',title:'Strengthen external exchange',description:'Secure a formal trade treaty with an independent court',progress:beninTradeTreatySecured?1:0,target:1,completed:beninTradeTreatySecured),
  CampaignObjective(id:'benin-charter',title:'Organise the city markets',description:'Establish a royal market and trade charter',progress:beninTradeCharterEstablished?1:0,target:1,completed:beninTradeCharterEstablished),
  CampaignObjective(id:'benin-support',title:'Maintain public confidence',description:'Raise average public support to 65%',progress:empire.publicSupport.clamp(0,65),target:65,completed:empire.publicSupport>=65),
  CampaignObjective(id:'benin-stability',title:'Preserve royal stability',description:'Maintain realm stability at 72 or higher',progress:stability.clamp(0,72),target:72,completed:stability>=72),
  CampaignObjective(id:'benin-treasury',title:'Secure royal finances',description:'Hold at least 300 coin in the royal treasury',progress:treasury.clamp(0,300),target:300,completed:treasury>=300),
 ]:[

  CampaignObjective(id:'support',title:'Earn public confidence',description:'Raise average public support to 70%',progress:empire.publicSupport.clamp(0,70),target:70,completed:empire.publicSupport>=70),
  CampaignObjective(id:'stability',title:'Secure the realm',description:'Raise realm stability to 75',progress:stability.clamp(0,75),target:75,completed:stability>=75),
  CampaignObjective(id:'treasury',title:'Strengthen the treasury',description:'Hold at least 250 coin',progress:treasury.clamp(0,250),target:250,completed:treasury>=250),
  CampaignObjective(id:'projects',title:'Invest in the realm',description:'Complete two public development projects',progress:developmentProjectsCompleted.clamp(0,2),target:2,completed:developmentProjectsCompleted>=2),
  CampaignObjective(id:'trade',title:'Open regional exchange',description:'Secure at least one trade agreement',progress:activeTradeAgreements.clamp(0,1),target:1,completed:activeTradeAgreements>=1),
  CampaignObjective(id:'province',title:'Settle the provincial question',description:'Resolve the provincial authority crisis',progress:provinceCrisisResolved?1:0,target:1,completed:provinceCrisisResolved),
  CampaignObjective(id:'throne',title:'Resolve the court claim',description:'Settle any outstanding throne claim',progress:throneClaims.where((claim)=>!claim.resolved).isEmpty?1:0,target:1,completed:throneClaims.where((claim)=>!claim.resolved).isEmpty),
 ];
 final Map<String,int> technologyLevels={'Agriculture':0,'Construction':0,'Metallurgy & Craft':0,'Commerce':0,'Education & Knowledge':0,'Military Organisation':0};
 int marriageCount=0,children=0;
 bool spousePregnant=false;
 int? pregnancyStartDay;
 final List<DynastyMember> dynastyMembers=[];
 final List<WorldNews> news=[];
 final List<WarCampaign> wars=[];
 final List<ThroneClaim> throneClaims=[];
 final List<InternalConflictRecord> internalConflicts=[];
 final List<CovertPlotRecord> covertPlots=[];
 final List<WorldPerson> people=[
  WorldPerson(name:'Akinwale Adebayo',role:'Chief Adviser · Royal council',rank:PoliticalRank.official,culture:'yoruba',origin:'Oyo polity',age:46,birthYear:1454,biography:'A senior court adviser trusted to coordinate petitions, counsel and the daily business of the royal household.',traits:['Patient negotiator','Court experience','Well-connected'],stats:CharacterStats(trust:64,loyalty:72,influence:70,intrigue:48,detection:56)),
  WorldPerson(name:'Adeyemi Akinyemi',role:'Provincial King · Subordinate ruler',rank:PoliticalRank.king,culture:'yoruba',origin:'Oyo polity',age:39,birthYear:1461,biography:'A subordinate ruler responsible for local administration and maintaining relationships with the central court.',traits:['Ambitious','Influential','Strong local support'],stats:CharacterStats(trust:42,loyalty:38,influence:82,ambition:76,legitimacy:75,intrigue:62,detection:45)),
  WorldPerson(name:'Babatunde Ogundipe',role:'Court Scholar',rank:PoliticalRank.official,culture:'yoruba',origin:'Oyo polity',age:52,birthYear:1448,biography:'A respected scholar who preserves records, advises on custom and interprets reports from across the realm.',traits:['Learned','Observant','Measured'],stats:CharacterStats(trust:70,intelligence:86,detection:68)),
  WorldPerson(name:'Kehinde Balogun',role:'Military Commander',rank:PoliticalRank.commander,culture:'yoruba',origin:'Oyo polity',age:35,birthYear:1465,biography:'A senior commander who coordinates the realm’s forces and advises the ruler on readiness and logistics.',traits:['Disciplined','Pragmatic','Command experience'],stats:CharacterStats(trust:48,loyalty:54,influence:77,ambition:63,intrigue:51)),
 ];
 final List<String> activePlots=[];
 int? lastLawReminderDay;
 int playerDetection=24;
 int playerIntrigue=45;
 int generatedPersonCounter=4;
 bool rivalPlotActive=false,rivalPlotDiscovered=false;
 String rivalPlotter='Adeyemi Akinyemi';
 int get year=>1500+(day-1)~/365;
 int get dayOfYear=>(day-1)%365+1;
 bool get lawReviewDue=>day-lawsLastReviewedDay>=1460;
 void advanceDays(int days){
  if(days<=0||campaignOutcome!=CampaignOutcome.active)return;
  for(var i=0;i<days&&campaignOutcome==CampaignOutcome.active;i++){advanceDay();}
 }
 void advanceDay(){
  if(campaignOutcome!=CampaignOutcome.active)return;
  day++;empire.completeTraining(day);empire.expireTimedRecords(day);
  if(day%30==0){
   _advanceIndependentRealms();
   treasury+=empire.totalCoinYield*30;
   if(isBeninCampaign){treasury+=(beninGuildCompactEstablished?12:4)+(beninTradeCharterEstablished?14:0);if(beninCourtConfidence<35)stability=(stability-2).clamp(0,100);}
   food=(food-6+foodProductionBonus).clamp(0,999).toInt();
   final subordinate=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;
   if(subordinate!=null){if(stability>=65&&empire.publicSupport>=60){subordinate.stats.loyalty=(subordinate.stats.loyalty+1).clamp(0,100);}else{subordinate.stats.loyalty=(subordinate.stats.loyalty-1).clamp(0,100);}}
   if(food==0){starvationMonths++;stability=(stability-8).clamp(0,100);_adjustPublicSupport(-4);record('Food shortage','Food reserves are exhausted. Public confidence and stability are falling.',NewsCategory.economy);}
   else if(food<20){stability=(stability-3).clamp(0,100);_adjustPublicSupport(-1);record('Food reserves running low','The court is warned that food supplies need attention.',NewsCategory.economy);}else{starvationMonths=0;}
   if(provinceCrisisPending){stability=(stability-1).clamp(0,100);record('Provincial pressure continues','The provincial delegation is still waiting for the court to answer its request.',NewsCategory.politics);}
   if(enableStewardshipCampaign&&starvationMonths>=3){_finishCampaign(CampaignOutcome.defeat,'The realm could not recover from prolonged food shortages.');}
  }
  if(isBeninCampaign&&day==120&&!beninCourtQuestionResolved&&!beninCourtQuestionPending){beninCourtQuestionPending=true;record('Royal court confidence question','Senior court voices request a formal hearing on the balance between palace administration, specialist guild responsibilities and city exchange. The Oba must decide how the court will work together.',NewsCategory.politics);}
  if(day==30&&!isBeninCampaign){
   final claimant=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;
   if(claimant!=null&&claimant.stats.loyalty<45&&claimant.stats.ambition>=65&&claimant.stats.influence>=70&&claimant.stats.legitimacy>=60&&!throneClaims.any((claim)=>claim.claimant==claimant.name)){raiseThroneClaim(claimant.name,'ambition amid declining royal loyalty',claimant.stats.influence);}
  }
  if(enableStewardshipCampaign&&day==90&&!provinceCrisisResolved&&!provinceCrisisPending){provinceCrisisPending=true;record('Provincial authority crisis','The provincial delegation has renewed its request for greater local authority. The court must decide whether to recognise its request or reject it.',NewsCategory.politics);}
  if(lawReviewDue&&day-lawsLastReviewedDay==1460){lastLawReminderDay=day;news.insert(0,WorldNews(day,'Four-year law review due','The council calendar calls for a review of laws and institutions.',NewsCategory.politics));}
  if(spousePregnant&&pregnancyStartDay!=null&&day-pregnancyStartDay!>=280){spousePregnant=false;pregnancyStartDay=null;children++;news.insert(0,WorldNews(day,'A child is born','A new member joins the household and may later enter the succession record.',NewsCategory.family));}
  _evaluateCampaign();
 }
 void _seedAiRealmRelations(){
  aiRealmRelations.clear();
  for(var i=0;i<aiRealms.length;i++){for(var j=i+1;j<aiRealms.length;j++){
   final a=aiRealms[i],b=aiRealms[j];
   final seed=(a.id.codeUnits.fold<int>(0,(v,c)=>v+c)*31+b.id.codeUnits.fold<int>(0,(v,c)=>v+c))%41;
   aiRealmRelations.add(AiRealmRelation(firstRealm:a.id,secondRealm:b.id,trust:35+seed,grievance:seed%12));
  }}
 }
 AiRealmRelation? aiRelation(String first,String second)=>aiRealmRelations.where((r)=>r.connects(first,second)).firstOrNull;
 void _advanceAiRealmDiplomacy(){
  for(final relation in aiRealmRelations){
   if(relation.tradeUntilDay>0&&relation.tradeUntilDay<=day){relation.tradeUntilDay=0;relation.lastAction='Trade agreement expired';}
   if(relation.nonAggressionUntilDay>0&&relation.nonAggressionUntilDay<=day){relation.nonAggressionUntilDay=0;relation.lastAction='Non-aggression pact expired';}
   final first=aiRealmById(relation.firstRealm),second=aiRealmById(relation.secondRealm);
   if(first==null||second==null)continue;
   if(first.stability<35||second.stability<35||first.grievance>=65||second.grievance>=65){
    relation.grievance=(relation.grievance+4).clamp(0,100);
    relation.trust=(relation.trust-2).clamp(0,100);
   }else if(relation.tradeUntilDay<=day&&relation.nonAggressionUntilDay<=day&&
    first.ambition>=70&&second.ambition>=70&&relation.trust<60){
    relation.grievance=(relation.grievance+6).clamp(0,100);
    relation.trust=(relation.trust-2).clamp(0,100);
    relation.lastAction=relation.grievance>=50?'Rivalry deepens':'Competing ambitions';
   }else if(first.isStable&&second.isStable){
    relation.grievance=(relation.grievance-2).clamp(0,100);
    relation.trust=(relation.trust+2).clamp(0,100);
   }
   if(relation.tradeUntilDay<=day&&relation.nonAggressionUntilDay<=day&&relation.trust>=78&&relation.grievance<20&&first.tradeLinks<5&&second.tradeLinks<5){
    relation.tradeUntilDay=day+365;relation.lastAction='Autonomous trade accord';
    first.tradeLinks=(first.tradeLinks+1).clamp(0,10);second.tradeLinks=(second.tradeLinks+1).clamp(0,10);
    first.treasury=(first.treasury+12).clamp(0,999);second.treasury=(second.treasury+12).clamp(0,999);
    record('Foreign courts establish trade','${first.name} and ${second.name} have established an autonomous trade accord. The wider political world is changing without your intervention.',NewsCategory.diplomacy);
   }else if(relation.tradeUntilDay<=day&&relation.nonAggressionUntilDay<=day&&relation.trust<=18&&relation.grievance>=65&&first.ambition>=65&&second.ambition>=65){relation.lastAction='Rivalry deepens';relation.grievance=(relation.grievance+2).clamp(0,100);}
   else if(relation.nonAggressionUntilDay<=day&&relation.trust>=88&&relation.grievance<10&&day-relation.lastDecisionDay>=365){relation.nonAggressionUntilDay=day+180;relation.lastAction='Autonomous non-aggression pact';}
   if(relation.tradeUntilDay<=day&&relation.nonAggressionUntilDay<=day){
    _considerAiWar(relation,first,second);
   }
   relation.lastDecisionDay=day;
  }
 }
 void _considerAiWar(AiRealmRelation relation,AiRealmState first,AiRealmState second){
  if(relation.trust>22||relation.grievance<68||first.ambition<55||second.ambition<55)return;
  if(first.stability<45||second.stability<45||first.treasury<35||second.treasury<35)return;
  if(relation.nonAggressionUntilDay>day)return;
  if(aiWars.any((war)=>war.isActive&&
   (war.attacker==first.id||war.defender==first.id||war.attacker==second.id||war.defender==second.id))){return;}
  final firstScore=first.military+first.ambition~/2+first.treasury~/20;
  final secondScore=second.military+second.ambition~/2+second.treasury~/20;
  final attacker=firstScore==secondScore?(first.id.compareTo(second.id)<0?first:second):(firstScore>secondScore?first:second);
  final defender=identical(attacker,first)?second:first;
  const disputes=[
   'a dispute over authority along a shared regional frontier',
   'competing claims over a regional tribute route',
   'a refusal to recognise the neighbouring court’s political standing',
   'a dispute over tolls and access to an important market road',
  ];
  final disputeIndex=(first.id.codeUnits.fold<int>(0,(sum,c)=>sum+c)+second.id.codeUnits.fold<int>(0,(sum,c)=>sum+c)+day) % disputes.length;
  final dispute=disputes[disputeIndex];
  first.treasury-=35;second.treasury-=35;
  first.stability=(first.stability-2).clamp(0,100);
  second.stability=(second.stability-2).clamp(0,100);
  first.grievance=(first.grievance+6).clamp(0,100);
  second.grievance=(second.grievance+6).clamp(0,100);
  relation.tradeUntilDay=0;
  relation.trust=(relation.trust-8).clamp(0,100);
  relation.lastAction='War declared over political dispute';
  aiWars.add(AiWarRecord(
   id:'ai-war-${attacker.id}-${defender.id}-$day',
   attacker:attacker.id,defender:defender.id,dispute:dispute,
   startedDay:day,lastPhaseDay:day,
  ));
  record('Foreign war begins',
   '${attacker.name} has declared war on ${defender.name} over $dispute. Both courts have acted independently; this is an alternate-history simulation dispute, not a documented historical claim.',
   NewsCategory.war);
 }
 void _advanceAiWars(){
  for(final war in aiWars.where((entry)=>entry.isActive)){
   if(day-war.lastPhaseDay<30)continue;
   final attacker=aiRealmById(war.attacker),defender=aiRealmById(war.defender);
   if(attacker==null||defender==null)continue;
   war.lastPhaseDay=day;war.phaseCount++;
   war.attackerSupply=(war.attackerSupply+(attacker.food>=20?1:-7)).clamp(0,100);
   war.defenderSupply=(war.defenderSupply+(defender.food>=20?1:-7)).clamp(0,100);
   final attackerPower=attacker.military+war.attackerMorale~/3+war.attackerSupply~/4+war.attackerSupport~/5-war.attackerExhaustion~/3;
   final defenderPower=defender.military+war.defenderMorale~/3+war.defenderSupply~/4+war.defenderSupport~/5-war.defenderExhaustion~/3;
   final shift=((attackerPower-defenderPower)~/10).clamp(-12,12);
   war.progress=(war.progress+shift).clamp(0,100);
   war.attackerExhaustion=(war.attackerExhaustion+9).clamp(0,100);
   war.defenderExhaustion=(war.defenderExhaustion+9).clamp(0,100);
   war.attackerMorale=(war.attackerMorale+(shift>0?1:-2)).clamp(0,100);
   war.defenderMorale=(war.defenderMorale+(shift<0?1:-2)).clamp(0,100);
   war.attackerSupport=(war.attackerSupport-2).clamp(0,100);
   war.defenderSupport=(war.defenderSupport-2).clamp(0,100);
   attacker.treasury=(attacker.treasury-5).clamp(0,999);
   defender.treasury=(defender.treasury-5).clamp(0,999);
   attacker.food=(attacker.food-3).clamp(0,150);
   defender.food=(defender.food-3).clamp(0,150);
   attacker.stability=(attacker.stability-1).clamp(0,100);
   defender.stability=(defender.stability-1).clamp(0,100);
   record('Foreign war phase',
    '${attacker.name} and ${defender.name} have completed another campaign season. Progress stands at ${war.progress}/100; war exhaustion is ${war.attackerExhaustion} against ${war.defenderExhaustion}.',
    NewsCategory.war);
   if(war.progress>=90){_finishAiWar(war,attacker,defender,AiWarStatus.attackerVictory);continue;}
   if(war.progress<=10){_finishAiWar(war,attacker,defender,AiWarStatus.defenderVictory);continue;}
   final attackerWantsPeace=war.attackerExhaustion>=36||attacker.stability<35||attacker.treasury<20;
   final defenderWantsPeace=war.defenderExhaustion>=36||defender.stability<35||defender.treasury<20;
   if((attackerWantsPeace||defenderWantsPeace||war.phaseCount>=6)&&war.phaseCount>=4){
    _finishAiWar(war,attacker,defender,AiWarStatus.negotiatedPeace);
   }
  }
 }
 void _finishAiWar(AiWarRecord war,AiRealmState attacker,AiRealmState defender,AiWarStatus outcome){
  if(!war.isActive)return;
  war.status=outcome;
  final relation=aiRelation(attacker.id,defender.id);
  final decisive=outcome==AiWarStatus.attackerVictory||outcome==AiWarStatus.defenderVictory;
  final winner=outcome==AiWarStatus.defenderVictory?defender:attacker;
  final loser=identical(winner,attacker)?defender:attacker;
  if(outcome==AiWarStatus.negotiatedPeace){
   war.settlement=war.progress>=65?'Reparations and renewed non-aggression':war.progress<=35?'Defensive reparations and renewed non-aggression':'Status quo peace and renewed non-aggression';
   final payer=war.progress>=65?defender:war.progress<=35?attacker:null;
   if(payer!=null){
    final recipient=identical(payer,attacker)?defender:attacker;
    final payment=payer.treasury>=15?15:payer.treasury;
    payer.treasury-=payment;recipient.treasury=(recipient.treasury+payment).clamp(0,999);
   }
  }else{
   war.settlement=identical(winner,attacker)?'Decisive victory':'Defensive victory';
   winner.treasury=(winner.treasury+18).clamp(0,999);
   loser.stability=(loser.stability-5).clamp(0,100);
  }
  attacker.stability=(attacker.stability+3).clamp(0,100);
  defender.stability=(defender.stability+3).clamp(0,100);
  attacker.grievance=(attacker.grievance-12).clamp(0,100);
  defender.grievance=(defender.grievance-12).clamp(0,100);
  war.truceUntilDay=day+1095;
  if(relation!=null){
   relation.nonAggressionUntilDay=war.truceUntilDay;
   relation.tradeUntilDay=0;
   relation.grievance=(relation.grievance-24).clamp(0,100);
   relation.trust=(relation.trust+(decisive?3:9)).clamp(0,100);
   relation.lastAction=outcome==AiWarStatus.negotiatedPeace?'Autonomous peace negotiated':'War ended in decisive victory';
  }
  final headline=outcome==AiWarStatus.negotiatedPeace?'Foreign courts negotiate peace':'Foreign war reaches a decisive outcome';
  record(headline,
   '${attacker.name} and ${defender.name} have ended their war. ${war.settlement}. A three-year non-aggression truce now protects the relationship. The player did not initiate or resolve this conflict.',
   NewsCategory.diplomacy);
 }
 void _advanceIndependentRealms(){for(final realm in aiRealms){realm.lastDecisionDay=day;if(realm.tradeTreatyUntilDay>0&&realm.tradeTreatyUntilDay<=day){realm.tradeTreatyUntilDay=0;activeTradeAgreements=(activeTradeAgreements-1).clamp(0,2);record('Trade treaty expired','The one-year trade treaty with ${realm.name} has ended. A new agreement may be negotiated.',NewsCategory.diplomacy);}if(realm.nonAggressionUntilDay>0&&realm.nonAggressionUntilDay<=day){realm.nonAggressionUntilDay=0;activeMilitaryPacts=(activeMilitaryPacts-1).clamp(0,1);record('Non-aggression pact expired','The six-month non-aggression pact with ${realm.name} has ended.',NewsCategory.diplomacy);}if(realm.playerGrievance>0&&day%90==0)realm.playerGrievance=(realm.playerGrievance-1).clamp(0,100);if(realm.playerTrust<100&&stability>=70&&day%60==0)realm.playerTrust=(realm.playerTrust+1).clamp(0,100);if(realm.playerGrievance>=65&&realm.playerTrust<30){realm.ambition=(realm.ambition+1).clamp(0,100);}final pressure=realm.stability<42||realm.food<20||realm.grievance>=55;if(pressure){realm.lastAction=AiPolicyAction.recover;realm.food=(realm.food+12).clamp(0,150);realm.stability=(realm.stability+4).clamp(0,100);realm.grievance=(realm.grievance-3).clamp(0,100);realm.treasury=(realm.treasury-8).clamp(0,999);}else if(realm.treasury>=65&&realm.stability>=55&&realm.ambition>=55){realm.lastAction=AiPolicyAction.invest;realm.treasury-=18;realm.stability=(realm.stability+2).clamp(0,100);realm.military=(realm.military+1).clamp(0,100);realm.food=(realm.food-2).clamp(0,150);}else if(realm.stability>=58&&realm.ambition>=65&&realm.tradeLinks<3){realm.lastAction=AiPolicyAction.negotiate;realm.tradeLinks++;realm.treasury+=8;realm.stability=(realm.stability+1).clamp(0,100);}else{realm.lastAction=AiPolicyAction.consolidate;realm.treasury+=12;realm.food=(realm.food+3).clamp(0,150);realm.stability=(realm.stability+1).clamp(0,100);}if(realm.food<15){realm.stability=(realm.stability-3).clamp(0,100);realm.grievance=(realm.grievance+4).clamp(0,100);}if(realm.treasury>220)realm.treasury=220;if(day%90==0)_assessPlayerRealm(realm);_considerAiDiplomaticOffer(realm);}if(day%90==0)_advanceAiRealmDiplomacy();_advanceAiWars();}
 void _assessPlayerRealm(AiRealmState realm){
  if(realm.lastAssessmentDay==day)return;
  realm.lastAssessmentDay=day;
  final previousTrust=realm.playerTrust;
  final previousGrievance=realm.playerGrievance;
  final publicSupport=empire.publicSupport;
  if(stability<40||publicSupport<35){realm.playerTrust=(realm.playerTrust-3).clamp(0,100);realm.playerGrievance=(realm.playerGrievance+6).clamp(0,100);}
  else if(stability>=75&&publicSupport>=70&&food>0){realm.playerTrust=(realm.playerTrust+2).clamp(0,100);realm.playerGrievance=(realm.playerGrievance-2).clamp(0,100);}
  if(previousGrievance<50&&realm.playerGrievance>=50){record('Foreign courts express concern','Foreign courts have become concerned about instability and declining public support in your realm. Their trust has weakened.',NewsCategory.diplomacy);}
  else if(previousTrust<70&&realm.playerTrust>=70){record('Foreign confidence improves','Your realm’s stability and public confidence have strengthened foreign trust. More diplomatic opportunities may follow.',NewsCategory.diplomacy);}
 }
 void _considerAiDiplomaticOffer(AiRealmState realm){
  if(realm.pendingDiplomaticOffer.isNotEmpty&&realm.pendingOfferExpiresDay<=day){realm.pendingDiplomaticOffer='';realm.pendingOfferExpiresDay=0;record('Diplomatic offer expired','The offer from ${realm.name} expired without a response.',NewsCategory.diplomacy);}
  if(realm.pendingDiplomaticOffer.isNotEmpty||realm.tradeTreatyUntilDay>day||realm.nonAggressionUntilDay>day||realm.playerTrust<65||realm.playerGrievance>=25||(realm.lastDiplomaticInitiativeDay>0&&day-realm.lastDiplomaticInitiativeDay<180)||!realm.isStable)return;
  final offer=realm.tradeLinks<3&&activeTradeAgreements<2?'trade':'nonAggression';
  if(offer=='nonAggression'&&(realm.playerTrust<75||activeMilitaryPacts>=1))return;
  realm.pendingDiplomaticOffer=offer;realm.pendingOfferExpiresDay=day+90;realm.lastDiplomaticInitiativeDay=day;
  record(offer=='trade'?'Foreign trade proposal':'Foreign peace proposal',offer=='trade'?'${realm.name} has proposed a one-year trade treaty. The court awaits your response.':'${realm.name} has proposed a six-month non-aggression pact. The court awaits your response.',NewsCategory.diplomacy);
 }
 bool respondToAiOffer(String realmId,{required bool accept}){
  final realm=aiRealmById(realmId);if(realm==null||realm.pendingDiplomaticOffer.isEmpty||realm.pendingOfferExpiresDay<=day||campaignOutcome!=CampaignOutcome.active)return false;
  final offer=realm.pendingDiplomaticOffer;
  if(accept&&((offer=='trade'&&activeTradeAgreements>=2)||(offer=='nonAggression'&&activeMilitaryPacts>=1)))return false;
  realm.pendingDiplomaticOffer='';realm.pendingOfferExpiresDay=0;
  if(accept){
   if(offer=='trade'){activeTradeAgreements++;realm.tradeTreatyUntilDay=day+365;realm.tradeLinks=(realm.tradeLinks+1).clamp(0,10);record('Foreign trade treaty accepted','Your court accepted the one-year trade treaty proposed by ${realm.name}.',NewsCategory.diplomacy);}
   else{activeMilitaryPacts++;realm.nonAggressionUntilDay=day+180;record('Non-aggression pact accepted','Your court accepted the six-month non-aggression pact proposed by ${realm.name}.',NewsCategory.diplomacy);}
   realm.playerTrust=(realm.playerTrust+4).clamp(0,100);
  }else{realm.playerTrust=(realm.playerTrust-3).clamp(0,100);realm.playerGrievance=(realm.playerGrievance+5).clamp(0,100);record('Foreign proposal declined','Your court declined ${realm.name}’s diplomatic proposal. Relations have cooled slightly.',NewsCategory.diplomacy);}
  return true;
 }
 void _configureBeninStart(){
  treasury=155;food=105;knowledge=16;stability=72;
  beninCourtConfidence=62;
  empire.playerReligion='Edo traditional religion';
  empire.territories.clear();
  empire.territories.addAll([
   RulingTerritory(id:'benin-city-core',name:'Benin City · Royal and civic core',city:'Benin City',region:'Edo country',ruler:playerName,rulerTitle:'Oba',ownerRealm:startingPolity,isImperialHolding:true,population:42000,prosperity:66,publicSupport:64,barracks:2,trade:68,governance:72,military:55,strategy:58,religion:'Edo traditional religion',coinName:'Royal market dues',lat:6.34,lon:5.62),
   RulingTerritory(id:'benin-market-quarter',name:'City market quarter · simulation district',city:'Benin City market quarter',region:'Edo country',ruler:'Market representatives',rulerTitle:'Civic delegation',ownerRealm:startingPolity,population:18000,prosperity:58,publicSupport:59,barracks:0,trade:74,governance:54,military:20,strategy:35,religion:'Edo traditional religion',coinName:'Market dues',lat:6.35,lon:5.63),
  ]);
  people.clear();
  people.addAll([
   WorldPerson(name:'Ozolua',role:'Oba of Benin · historical campaign ruler',rank:PoliticalRank.king,culture:'edo',origin:'Kingdom of Benin',age:0,birthYear:0,biography:'Historical ruler associated with Benin around 1500. No securely established birth year is supplied here. His exact end date is disputed: museum chronologies often place Esigie’s succession around 1504, while a peer-reviewed study argues for c.1516.',traits:['Royal authority','Experienced ruler','Historical chronology disputed'],stats:CharacterStats(trust:68,respect:78,loyalty:80,influence:94,ambition:70,legitimacy:88,intelligence:68)),
   WorldPerson(name:WorldNameRegistry.fullNameFor('edo',701),role:'Royal household adviser · procedural character',rank:PoliticalRank.official,culture:'edo',origin:'Benin City',age:51,birthYear:1449,biography:'A procedurally generated court adviser representing the kind of administrative voice needed in the simulation; not a documented historical individual.',traits:['Court experience','Measured counsel','Local connections'],stats:CharacterStats(trust:68,loyalty:72,influence:66,intelligence:70)),
   WorldPerson(name:WorldNameRegistry.fullNameFor('edo',702),role:'Palace craft guild liaison · procedural character',rank:PoliticalRank.official,culture:'edo',origin:'Benin City',age:42,birthYear:1458,biography:'A procedurally generated representative used to model specialist guild interests. The profile is fictional and does not claim a named historical guild officer.',traits:['Craft knowledge','Guild connections','Practical negotiator'],stats:CharacterStats(trust:61,loyalty:65,influence:72,intelligence:62)),
   WorldPerson(name:WorldNameRegistry.fullNameFor('edo',703),role:'City market representative · procedural character',rank:PoliticalRank.subject,culture:'edo',origin:'Benin City',age:38,birthYear:1462,biography:'A procedurally generated civic representative who models market concerns in the campaign; not a documented historical individual.',traits:['Commercial experience','Community ties','Independent voice'],stats:CharacterStats(trust:58,loyalty:60,influence:59,intelligence:64)),
  ]);
 }
 void _applyStartingBackground(){
  switch(playerBackground){
   case 'Merchant family':treasury+=25;for(final t in empire.territories){t.trade=(t.trade+5).clamp(0,100);}break;
   case 'Craft community':knowledge+=3;for(final t in empire.territories){t.prosperity=(t.prosperity+3).clamp(0,100);}break;
   case 'Rural household':food+=20;_adjustPublicSupport(2);break;
   default:stability=(stability+3).clamp(0,100);break;
  }
  switch(playerAmbition){
   case 'Build commercial influence':treasury+=15;break;
   case 'Become a respected scholar':knowledge+=3;break;
   case 'Strengthen my community':_adjustPublicSupport(3);stability=(stability+2).clamp(0,100);break;
   default:_adjustPublicSupport(2);break;
  }
 }
 void _adjustPublicSupport(int amount){for(final t in empire.territories){t.publicSupport=(t.publicSupport+amount).clamp(0,100);}}
 void _finishCampaign(CampaignOutcome outcome,String reason){
  if(campaignOutcome!=CampaignOutcome.active)return;
  campaignOutcome=outcome;campaignOutcomeReason=reason;speed=0;
  record(outcome==CampaignOutcome.victory?'The realm is secure':'The campaign has ended',reason,NewsCategory.politics);
 }
 void _evaluateCampaign(){
  if(!enableStewardshipCampaign)return;
  if(campaignOutcome!=CampaignOutcome.active)return;
  if(stability<=0){_finishCampaign(CampaignOutcome.defeat,'Realm stability collapsed and the court lost the ability to govern.');return;}
  if(campaignObjectives.every((o)=>o.completed)){_finishCampaign(CampaignOutcome.victory,isBeninCampaign?'You secured the royal court, established guild and market institutions, patronised craft production, strengthened external exchange and preserved the treasury.':'You secured public confidence, strengthened the court, invested in the realm, opened trade and settled the provincial question.');return;}
  if(day>=campaignDeadlineDay){_finishCampaign(CampaignOutcome.defeat,isBeninCampaign?'The four-year royal court deadline passed before all Benin objectives were completed.':'The three-year stewardship deadline passed before all Oyo campaign objectives were completed.');}
 }
 bool holdBeninCourtAudience(){
  if(!isBeninCampaign||treasury<20||day-beninLastAudienceDay<90||campaignOutcome!=CampaignOutcome.active)return false;
  treasury-=20;beninLastAudienceDay=day;beninCourtConfidence=(beninCourtConfidence+5).clamp(0,100);
  final guild=people.where((p)=>p.role.contains('guild liaison')).firstOrNull;
  final market=people.where((p)=>p.role.contains('market representative')).firstOrNull;
  final adviser=people.where((p)=>p.role.contains('household adviser')).firstOrNull;
  if(guild!=null){guild.stats.trust=(guild.stats.trust+5).clamp(0,100);guild.stats.loyalty=(guild.stats.loyalty+4).clamp(0,100);}
  if(market!=null){market.stats.trust=(market.stats.trust+5).clamp(0,100);market.stats.loyalty=(market.stats.loyalty+3).clamp(0,100);}
  if(adviser!=null)adviser.stats.trust=(adviser.stats.trust+3).clamp(0,100);
  stability=(stability+1).clamp(0,100);
  record('Royal court audience','The Oba heard petitions from palace advisers, craft guild representatives and city market voices. Relationships and court confidence improved.',NewsCategory.politics);
  advanceDays(15);return true;
 }
 bool resolveBeninCourtQuestion({required bool recogniseGuildVoice}){
  if(!isBeninCampaign||!beninCourtQuestionPending||beninCourtQuestionResolved)return false;
  final guild=people.where((p)=>p.role.contains('guild liaison')).firstOrNull;
  final market=people.where((p)=>p.role.contains('market representative')).firstOrNull;
  if(recogniseGuildVoice){
   if(treasury<25)return false;
   treasury-=25;beninCourtConfidence=(beninCourtConfidence+14).clamp(0,100);stability=(stability+5).clamp(0,100);_adjustPublicSupport(3);
   if(guild!=null)guild.stats.loyalty=(guild.stats.loyalty+10).clamp(0,100);
   if(market!=null)market.stats.trust=(market.stats.trust+8).clamp(0,100);
   record('Court compact affirmed','The Oba authorised a consultative arrangement for guild and market voices. Court confidence improved; the decision is a campaign simulation, not a claim about a documented 1500 constitutional reform.',NewsCategory.politics);
  }else{
   beninCourtConfidence=(beninCourtConfidence-12).clamp(0,100);stability=(stability-5).clamp(0,100);_adjustPublicSupport(-2);
   if(guild!=null)guild.stats.loyalty=(guild.stats.loyalty-8).clamp(0,100);
   if(market!=null)market.stats.trust=(market.stats.trust-6).clamp(0,100);
   record('Court authority retained','The Oba retained a narrower palace-led process. Royal authority remains clear, but guild and market confidence has weakened.',NewsCategory.politics);
  }
  beninCourtQuestionPending=false;beninCourtQuestionResolved=true;_evaluateCampaign();return true;
 }
 bool establishBeninGuildCompact(){
  if(!isBeninCampaign||beninGuildCompactEstablished||!_canSpend(70))return false;
  treasury-=70;beninGuildCompactEstablished=true;knowledge+=4;stability=(stability+3).clamp(0,100);
  record('Guild compact established','The palace formalised a working compact with specialist craft guild traditions. Guild service, commissions and recurring royal dues now contribute to the city economy.',NewsCategory.economy);
  advanceDays(30);return true;
 }
 bool commissionBeninCraftwork(){
  if(!isBeninCampaign||!beninGuildCompactEstablished||beninCraftCommissionsCompleted>=2||!_canSpend(45))return false;
  treasury-=45;beninCraftCommissionsCompleted++;knowledge+=2;beninCourtConfidence=(beninCourtConfidence+3).clamp(0,100);
  record('Royal craft commission completed','A palace-sponsored craft commission has been completed through specialist guild production. The work increases court prestige and skilled production capacity.',NewsCategory.economy);
  advanceDays(30);return true;
 }
 bool secureBeninTradeTreaty(){if(!isBeninCampaign||beninTradeTreatySecured)return false;if(!proposeAiTradeTreaty('portugal'))return false;beninTradeTreatySecured=true;record('Portuguese trade treaty concluded','The court secured a one-year trade treaty with the Portuguese monarchy. This is an alternate-history campaign outcome, not a claim that this exact treaty was signed in 1500.',NewsCategory.diplomacy);return true;}
 bool establishBeninTradeCharter(){
  if(!isBeninCampaign||beninTradeCharterEstablished||!_canSpend(65))return false;
  treasury-=65;beninTradeCharterEstablished=true;knowledge+=3;
  for(final t in empire.territories){t.trade=(t.trade+10).clamp(0,100);t.prosperity=(t.prosperity+4).clamp(0,100);}
  record('Royal market charter issued','The court standardised market dues and commercial privileges in the city simulation. Recurring market income improves the royal treasury.',NewsCategory.economy);
  advanceDays(30);return true;
 }
 bool _canSpend(int amount)=>campaignOutcome==CampaignOutcome.active&&treasury>=amount;
 bool buildGranary(){
  if(granaryBuilt||!_canSpend(65))return false;
  treasury-=65;food=(food+40).clamp(0,999).toInt();foodProductionBonus+=4;stability=(stability+2).clamp(0,100);developmentProjectsCompleted++;granaryBuilt=true;
  record('Royal granary completed','The new granary improves storage and strengthens the realm’s food resilience.',NewsCategory.economy);advanceDays(30);return true;
 }
 bool establishMarketCharter(){
  if(marketCharterEstablished||!_canSpend(85))return false;
  final market=empire.territories.where((t)=>t.id=='river-city').firstOrNull;if(market==null)return false;
  treasury-=85;market.prosperity=(market.prosperity+8).clamp(0,100);market.trade=(market.trade+12).clamp(0,100);_adjustPublicSupport(4);stability=(stability+1).clamp(0,100);developmentProjectsCompleted++;marketCharterEstablished=true;
  record('Market charter established','Merchants receive clearer market rules and the town gains a stronger basis for regional exchange.',NewsCategory.economy);advanceDays(30);return true;
 }
 bool improveRoadNetwork(){
  if(roadNetworkBuilt||!_canSpend(110))return false;
  treasury-=110;for(final t in empire.territories){t.trade=(t.trade+5).clamp(0,100);t.prosperity=(t.prosperity+3).clamp(0,100);}developmentProjectsCompleted++;roadNetworkBuilt=true;
  record('Road improvements completed','Routes between governed settlements are easier to maintain and local exchange becomes more reliable.',NewsCategory.economy);advanceDays(30);return true;
 }
 bool holdCouncilAssembly(){
  if(!_canSpend(35))return false;
  treasury-=35;stability=(stability+8).clamp(0,100);_adjustPublicSupport(3);
  final p=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;if(p!=null)p.stats.loyalty=(p.stats.loyalty+6).clamp(0,100);
  record('Council assembly held','The court heard competing interests, confirmed responsibilities and renewed its working agreement.',NewsCategory.politics);advanceDays(30);return true;
 }
 bool negotiateTradeAccord(){
  if(!_canSpend(50)||!signTrade())return false;
  treasury-=50;knowledge+=2;_adjustPublicSupport(2);record('Regional trade accord signed','A neighbouring market has agreed to a formal exchange arrangement.',NewsCategory.diplomacy);advanceDays(30);return true;
 }
 bool importFood(){
  if(!_canSpend(30))return false;
  treasury-=30;food=(food+40).clamp(0,999).toInt();record('Food supplies imported','Merchants have brought additional food into the realm.',NewsCategory.economy);advanceDays(30);return true;
 }
 bool holdPublicFestival(){
  if(publicFestivalHeld||!_canSpend(45))return false;
  treasury-=45;_adjustPublicSupport(3);stability=(stability+2).clamp(0,100);publicFestivalHeld=true;record('Public festival held','A public gathering strengthened ties between the court and local communities.',NewsCategory.family);advanceDays(30);return true;
 }
 bool resolveProvinceCrisis({required bool recogniseLocalAuthority}){
  if(!provinceCrisisPending||!_canSpend(recogniseLocalAuthority?40:0))return false;
  if(recogniseLocalAuthority){
   treasury-=40;stability=(stability+7).clamp(0,100);_adjustPublicSupport(5);
   final p=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;if(p!=null)p.stats.loyalty=(p.stats.loyalty+10).clamp(0,100);
   record('Local authority recognised','The court accepted a negotiated settlement that gives the provincial leadership a clearer role in local affairs.',NewsCategory.politics);
  }else{
   stability=(stability-8).clamp(0,100);_adjustPublicSupport(-5);
   final p=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;if(p!=null)p.stats.loyalty=(p.stats.loyalty-10).clamp(0,100);
   record('Provincial request rejected','The court refused the request. The central administration retains its position, but local confidence and loyalty have suffered.',NewsCategory.politics);
  }
  provinceCrisisPending=false;provinceCrisisResolved=true;advanceDays(15);return true;
 }
 bool resolveThroneClaim(String claimant,{required bool recognise}){
  final claim=throneClaims.where((c)=>c.claimant==claimant&&!c.resolved).firstOrNull;if(claim==null)return false;claim.resolved=true;
  final p=people.where((p)=>p.name==claimant).firstOrNull;
  if(recognise){stability=(stability+5).clamp(0,100);_adjustPublicSupport(2);if(p!=null)p.stats.loyalty=(p.stats.loyalty+8).clamp(0,100);record('Claimant recognised','The court recognised ${claim.claimant} and established a negotiated political settlement.',NewsCategory.politics);}
  else{stability=(stability-5).clamp(0,100);_adjustPublicSupport(-2);if(p!=null)p.stats.loyalty=(p.stats.loyalty-10).clamp(0,100);record('Claim rejected','The court rejected ${claim.claimant}’s claim. The dispute may continue to affect political relations.',NewsCategory.politics);}
  _evaluateCampaign();return true;
 }
 bool upgradeTechnology(String branch){if(!technologyLevels.containsKey(branch)||knowledge<5)return false;knowledge-=5;technologyLevels[branch]=technologyLevels[branch]!+1;record('Technology improved','$branch advanced to level ${technologyLevels[branch]}.',NewsCategory.economy);return true;}
 void _seedPlayerDynasty(){
  if(dynastyMembers.any((member)=>member.id=='player-ruler'))return;
  dynastyMembers.add(DynastyMember(
   id:'player-ruler',name:playerName,relationship:'Ruler',
   culture:isBeninCampaign?'edo':'yoruba',origin:startingPolity,
   biography:'The player-created ruler at the head of this campaign household. This is a campaign character, not a claim about a documented historical biography.',
   traits:const ['Player character','Dynasty founder'],
  ));
 }

 /// Adds one persistent family member. Parent/spouse links must point to records
 /// already in this dynasty register, preventing dangling references in saves.
 bool addDynastyMember({
  required String id,required String name,required String relationship,
  String? culture,String? origin,int? age,int? birthYear,
  String biography='A procedurally created member of the campaign household.',
  List<String>? traits,List<String>? parentIds,List<String>? spouseIds,
  bool isHistoricalRecord=false,
 }){
  final cleanId=id.trim(),cleanName=name.trim(),cleanRelationship=relationship.trim();
  if(cleanId.isEmpty||cleanName.isEmpty||cleanRelationship.isEmpty||
   dynastyMembers.any((member)=>member.id==cleanId)||
   (age!=null&&(age<0||age>120))){
   return false;
  }
  final parents=parentIds??const <String>[];
  final spouses=spouseIds??const <String>[];
  if(parents.any((parentId)=>!dynastyMembers.any((member)=>member.id==parentId))||
   spouses.any((spouseId)=>!dynastyMembers.any((member)=>member.id==spouseId))){
   return false;
  }
  dynastyMembers.add(DynastyMember(
   id:cleanId,name:cleanName,relationship:cleanRelationship,
   culture:culture??(isBeninCampaign?'edo':'yoruba'),
   origin:origin??startingPolity,age:age,birthYear:birthYear,
   biography:biography,traits:traits,parentIds:parents,spouseIds:spouses,
   isHistoricalRecord:isHistoricalRecord,
  ));
  record('Family record added','$cleanName was added to the dynasty register as $cleanRelationship.',NewsCategory.family);
  return true;
 }

 void announcePregnancy(){spousePregnant=true;pregnancyStartDay=day;news.insert(0,WorldNews(day,'Pregnancy announced','The royal household records an expected child.',NewsCategory.family));}
 void recordMarriage(){marriageCount++;news.insert(0,WorldNews(day,'Marriage recorded','A marriage strengthens a family connection and may affect dynastic relationships.',NewsCategory.family));}
 void reviewLaws(){lawsLastReviewedDay=day;stability=(stability+3).clamp(0,100);news.insert(0,WorldNews(day,'Laws reviewed','The ruler and council have completed the scheduled law review.',NewsCategory.politics));}

 AiRealmState? aiRealmById(String id)=>aiRealms.where((realm)=>realm.id==id).firstOrNull;
 bool improveAiRelations(String realmId){final realm=aiRealmById(realmId);if(realm==null||treasury<20||campaignOutcome!=CampaignOutcome.active)return false;treasury-=20;realm.playerTrust=(realm.playerTrust+12).clamp(0,100);realm.playerGrievance=(realm.playerGrievance-8).clamp(0,100);record('Diplomatic delegation received','Your court sent gifts and a formal delegation to ${realm.name}. Its trust in your realm has improved.',NewsCategory.diplomacy);return true;}
 bool proposeAiTradeTreaty(String realmId){final realm=aiRealmById(realmId);if(realm==null||treasury<30||activeTradeAgreements>=2||realm.tradeTreatyUntilDay>day||realm.playerTrust<45||realm.playerGrievance>=65||campaignOutcome!=CampaignOutcome.active)return false;treasury-=30;activeTradeAgreements++;realm.tradeTreatyUntilDay=day+365;realm.tradeLinks=(realm.tradeLinks+1).clamp(0,10);realm.playerTrust=(realm.playerTrust+5).clamp(0,100);record('Trade treaty concluded','A one-year trade treaty with ${realm.name} has opened new commercial channels.',NewsCategory.diplomacy);return true;}
 bool offerAiNonAggressionPact(String realmId){final realm=aiRealmById(realmId);if(realm==null||treasury<20||activeMilitaryPacts>=1||realm.nonAggressionUntilDay>day||realm.playerTrust<60||realm.playerGrievance>=35||campaignOutcome!=CampaignOutcome.active)return false;treasury-=20;activeMilitaryPacts++;realm.nonAggressionUntilDay=day+180;realm.playerTrust=(realm.playerTrust+4).clamp(0,100);record('Non-aggression pact signed','A six-month non-aggression pact with ${realm.name} has been signed.',NewsCategory.diplomacy);return true;}
 bool signTrade(){if(activeTradeAgreements>=2)return false;activeTradeAgreements++;return true;}
 bool signMilitaryPact(){if(activeMilitaryPacts>=1)return false;activeMilitaryPacts++;return true;}
 void generateRivalPlot(){rivalPlotActive=true;rivalPlotDiscovered=false;record('Court rumours','An unidentified political scheme may be developing, but there is not enough evidence to name anyone.',NewsCategory.intrigue);}
 bool investigatePlot(){if(!rivalPlotActive||rivalPlotDiscovered)return rivalPlotDiscovered;final rival=people.firstWhere((p)=>p.name==rivalPlotter);if(playerDetection+10>=rival.stats.intrigue){rivalPlotDiscovered=true;record('Political scheme exposed','Evidence points to $rivalPlotter. Trust and loyalty in the court require attention.',NewsCategory.intrigue);return true;}record('Investigation inconclusive','Your intelligence network has not gathered enough reliable information.',NewsCategory.intrigue);return false;}
 bool startCovertPlot(String targetName){if(!(empire.guildMembership[GuildKind.spyNetwork]??false)||covertPlots.any((p)=>!p.resolved)||!people.any((p)=>p.name==targetName&&!p.removedFromCourt))return false;covertPlots.add(CovertPlotRecord(id:'plot-$day-${covertPlots.length+1}',targetName:targetName,startedDay:day));record('High-risk court plot prepared','A covert political plot against $targetName has been opened. Its details remain abstract and its outcome depends on skills and detection.',NewsCategory.intrigue);return true;}
 bool hireCovertAgent(String plotId){final plot=covertPlots.where((p)=>p.id==plotId).firstOrNull;if(plot==null||plot.resolved||plot.agentName!=null||treasury<80)return false;final name=WorldNameRegistry.fullNameFor('yoruba',120+empire.spies.length);if(!empire.hireSpy(name,'Confidential retainer',45))return false;treasury-=80;plot.agentName=name;record('Covert agent recruited','A specialist has been assigned to the active court plot.',NewsCategory.intrigue);return true;}
 bool resolveCovertPlot(String plotId){final plot=covertPlots.where((p)=>p.id==plotId).firstOrNull;if(plot==null||plot.resolved||plot.agentName==null)return false;final target=people.where((p)=>p.name==plot.targetName).firstOrNull;final agent=empire.spies.where((p)=>p.name==plot.agentName).firstOrNull;if(target==null||agent==null)return false;final detection=target.stats.detection+target.stats.intrigue~/2;final plotScore=playerIntrigue+agent.skill;plot.resolved=true;if(plotScore>=detection+10){plot.succeeded=true;target.removedFromCourt=true;record('Court plot succeeded','${target.name} has been removed from the political stage. Succession, alliances and court influence may change.',NewsCategory.intrigue);return true;}plot.sponsorExposed=detection>=plotScore;if(plot.sponsorExposed){target.stats.trust=(target.stats.trust-20).clamp(0,100);target.stats.loyalty=(target.stats.loyalty-15).clamp(0,100);target.stats.grievance=(target.stats.grievance+20).clamp(0,100);}record('Court plot failed',plot.sponsorExposed?'${target.name} discovered the plot and suspects your involvement. Trust and loyalty have fallen.':'The plot failed, but its sponsor remains uncertain.',NewsCategory.intrigue);return false;}
 void startCampaign(HistoricalState state){if(wars.any((war)=>war.isActive&&war.defender=='Neighbouring polity'))return;wars.add(WarCampaign(attacker:startingPolity,defender:'Neighbouring polity',city:'Frontier settlement',lat:state.lat,lon:state.lon,startedDay:day,attackerStrength:_realmMilitaryStrength(startingPolity),defenderStrength:55,justification:'Sandbox test scenario'));record('War campaign begins','A fictional sandbox campaign is underway between $startingPolity and a neighbouring polity. The frontier settlement is marked on the map.',NewsCategory.war);}
 int _realmMilitaryStrength(String realm){final holdings=empire.territories.where((t)=>t.ownerRealm==realm).toList();if(holdings.isEmpty)return 35;final territoryScore=holdings.fold<int>(0,(sum,t)=>sum+t.militaryScore);final commandScore=empire.generals.fold<int>(0,(sum,g)=>sum+g.skill);return (territoryScore~/holdings.length+(empire.generals.isEmpty?0:commandScore~/empire.generals.length~/4)).clamp(20,100);}
 bool resolveWarEngagement(int index,{bool commitResources=true}){if(index<0||index>=wars.length)return false;final war=wars[index];if(!war.isActive||campaignOutcome!=CampaignOutcome.active)return false;final cost=35;if(commitResources&&treasury<cost)return false;if(commitResources)treasury-=cost;advanceDays(30);if(campaignOutcome!=CampaignOutcome.active||!war.isActive)return false;war.engagements++;final advantage=war.attackerStrength-war.defenderStrength+war.morale~/5+war.warSupport~/10+war.supply~/10;final gain=advantage>=25?38:advantage>=10?30:advantage>=0?24:advantage<=-20?12:17;war.progress=(war.progress+gain).clamp(0,100);war.warExhaustion=(war.warExhaustion+(advantage<0?17:11)).clamp(0,100);war.supply=(war.supply-(war.engagements.isOdd?13:9)).clamp(0,100);war.morale=(war.morale+(advantage>=0?3:-7)).clamp(0,100);war.warSupport=(war.warSupport-(war.warExhaustion>=50?5:2)).clamp(0,100);war.attackerStrength=(war.attackerStrength-(advantage<0?5:2)).clamp(10,100);war.defenderStrength=(war.defenderStrength-(advantage>=0?5:2)).clamp(10,100);if(war.progress>=100){war.status=WarStatus.attackerVictory;war.settlement='Attacker victory';final target=empire.territories.where((t)=>t.city==war.city||t.name==war.city||t.id==war.city).firstOrNull;if(target!=null){target.ownerRealm=startingPolity;target.publicSupport=(target.publicSupport-8).clamp(0,100);target.prosperity=(target.prosperity-5).clamp(0,100);}stability=(stability-3).clamp(0,100);record('Campaign victory','The ${war.city} campaign has ended in favour of $startingPolity after ${war.engagements} strategic phases. Local recovery and administration now require attention.',NewsCategory.war);}else if(war.warExhaustion>=72||war.supply==0||war.morale<=10||war.warSupport<=10){war.status=WarStatus.defenderVictory;war.settlement='Defender held the frontier';stability=(stability-7).clamp(0,100);record('Campaign turned back','The campaign for ${war.city} has been halted by exhaustion, weakening supplies, low morale or declining support.',NewsCategory.war);}else{record('Campaign report','The strategic contest for ${war.city} continues. Progress: ${war.progress}%. Supply: ${war.supply}%. Morale: ${war.morale}%. War exhaustion: ${war.warExhaustion}%.',NewsCategory.war);}return true;}
 bool negotiatePeaceWithTerms(int index,{required PeaceSettlement settlement}){if(index<0||index>=wars.length)return false;final war=wars[index];if(!war.isActive)return false;switch(settlement){case PeaceSettlement.statusQuo:war.settlement='Status quo ante';stability=(stability+2).clamp(0,100);break;case PeaceSettlement.reparations:if(war.progress<35||treasury<0)return false;treasury+=45;war.settlement='Reparations agreed';stability=(stability+1).clamp(0,100);break;case PeaceSettlement.territorialConcession:if(war.progress<65)return false;war.settlement='Territorial concession';final target=empire.territories.where((t)=>t.city==war.city||t.name==war.city||t.id==war.city).firstOrNull;if(target!=null){target.ownerRealm=startingPolity;target.publicSupport=(target.publicSupport-5).clamp(0,100);}stability=(stability-2).clamp(0,100);break;}war.status=WarStatus.negotiatedPeace;war.truceSigned=true;empire.recordCampaignPeace(war.defender,day);record('Peace treaty signed','A negotiated ${war.settlement.toLowerCase()} ends the campaign against ${war.defender}. A three-year truce now protects both sides.',NewsCategory.diplomacy);return true;}
 bool negotiatePeace(int index,{required bool acceptTerms}){if(index<0||index>=wars.length)return false;final war=wars[index];if(!war.isActive)return false;if(!acceptTerms){war.warExhaustion=(war.warExhaustion+8).clamp(0,100);record('Peace proposal declined','The proposed settlement with ${war.defender} was declined. Negotiations may be attempted again later.',NewsCategory.diplomacy);return true;}return negotiatePeaceWithTerms(index,settlement:PeaceSettlement.statusQuo);}
 bool startInternalConflict(){final ruler=people.firstWhere((p)=>p.rank==PoliticalRank.king);if(ruler.stats.loyalty>=45||ruler.stats.influence<60||internalConflicts.any((c)=>!c.resolved))return false;internalConflicts.add(InternalConflictRecord(ruler:ruler.name,challenger:playerName,day:day));stability=(stability-6).clamp(0,100);record('Internal ruler conflict','A political and military command dispute has broken out between the court and ${ruler.name}.',NewsCategory.war);return true;}
 void settleInternalConflict({required bool negotiated}){final conflict=internalConflicts.where((c)=>!c.resolved).firstOrNull;if(conflict==null)return;conflict.resolved=true;stability=(stability+(negotiated?5:-4)).clamp(0,100);record(negotiated?'Internal dispute settled':'Internal dispute suppressed',negotiated?'The ruler and challenger reached a political settlement.':'The dispute was contained, but grievances remain.',NewsCategory.politics);}
 void raiseThroneClaim(String claimant,String basis,int support){throneClaims.add(ThroneClaim(claimant:claimant,basis:basis,support:support.clamp(0,100)));stability=(stability-8).clamp(0,100);record('A throne claim is raised','$claimant has presented a $basis claim. Political recognition and support remain contested.',NewsCategory.politics);}
 PoliticalClaim? filePoliticalClaim({required String target,required String opponentRealm,required ClaimScope scope,required String basis})=>empire.fileClaim(id:'claim-$day-${empire.claims.length+1}',target:target,opponentRealm:opponentRealm,scope:scope,basis:basis,day:day);
 bool holdPoliticalMeeting(String id)=>empire.holdClaimMeeting(id,day);
 bool resolvePoliticalClaim(String id,{required bool accepted})=>empire.resolveClaim(id,accepted:accepted,day:day);
 bool launchClaimedCampaign(String id){final claim=empire.claims.where((c)=>c.id==id).firstOrNull;if(claim==null||treasury<50||aiRealmById(claim.opponentRealm)==null)return false;if(wars.any((war)=>war.isActive&&war.defender==claim.opponentRealm))return false;if(day<empire.truceEndDay(claim.opponentRealm))return false;final launched=empire.canLaunchClaimedCampaign(id,day:day);if(launched){final target=empire.territories.where((t)=>t.id==claim.target||t.name==claim.target||t.city==claim.target).firstOrNull;final city=target?.city??claim.target;final point=historicalStates1500.first;treasury-=50;stability=(stability-2).clamp(0,100);final opponent=aiRealmById(claim.opponentRealm)!;opponent.playerGrievance=(opponent.playerGrievance+8).clamp(0,100);wars.add(WarCampaign(attacker:startingPolity,defender:claim.opponentRealm,city:city,lat:target?.lat??point.lat,lon:target?.lon??point.lon,startedDay:day,attackerStrength:_realmMilitaryStrength(startingPolity),defenderStrength:opponent.military,justification:claim.basis,claimId:claim.id));record('Claim campaign begins','A campaign has begun over ${claim.label.toLowerCase()}: ${claim.target}. Declaration costs 50 coin and strains relations with ${opponent.name}. Supply, morale, public support and military strength will shape the outcome.',NewsCategory.war);}return launched;}
 void concludeCampaignWithTruce(String otherRealm){for(var i=0;i<wars.length;i++){if(wars[i].isActive&&wars[i].defender==otherRealm){negotiatePeace(i,acceptTerms:true);}}}
 void addGeneratedPerson({String culture='yoruba',String role='Court visitor',PoliticalRank rank=PoliticalRank.subject,String? origin}) {
  var name=WorldNameRegistry.fullNameFor(culture,generatedPersonCounter);
  while(people.any((person)=>person.name==name)){generatedPersonCounter++;name=WorldNameRegistry.fullNameFor(culture,generatedPersonCounter);}
  final index=generatedPersonCounter++;
  final age=18+(index*7)%45;
  final home=origin??startingPolity;
  people.add(WorldPerson(
   name:name,role:role,rank:rank,culture:culture,origin:home,age:age,birthYear:year-age,
   biography:'A $role from $home who has entered the royal world. Their standing, loyalties and influence develop as the simulation progresses.',
   traits:rank==PoliticalRank.king?const ['Local authority','Political ambition','Regional connections']:const ['Community connections','Personal ambition','Court potential'],
  ));
  record('A new person arrives','$name has arrived at court as a $role.',NewsCategory.politics);
 }

 Map<String, dynamic> toSaveData() => {
  'day':day,'speed':speed,'lawsLastReviewedDay':lawsLastReviewedDay,
  'playerName':playerName,'startingPolity':startingPolity,'playerRole':playerRole,
  'playerBackground':playerBackground,'playerAmbition':playerAmbition,
  'enableStewardshipCampaign':enableStewardshipCampaign,
  'treasury':treasury,'food':food,'knowledge':knowledge,'stability':stability,
  'activeTradeAgreements':activeTradeAgreements,'activeMilitaryPacts':activeMilitaryPacts,
  'campaignOutcome':campaignOutcome.name,'campaignOutcomeReason':campaignOutcomeReason,
  'beninCraftCommissionsCompleted':beninCraftCommissionsCompleted,'beninGuildCompactEstablished':beninGuildCompactEstablished,'beninTradeCharterEstablished':beninTradeCharterEstablished,'beninTradeTreatySecured':beninTradeTreatySecured,'beninCourtQuestionPending':beninCourtQuestionPending,'beninCourtQuestionResolved':beninCourtQuestionResolved,'beninCourtConfidence':beninCourtConfidence,'beninLastAudienceDay':beninLastAudienceDay,
  'developmentProjectsCompleted':developmentProjectsCompleted,'foodProductionBonus':foodProductionBonus,
  'starvationMonths':starvationMonths,'granaryBuilt':granaryBuilt,
  'marketCharterEstablished':marketCharterEstablished,'roadNetworkBuilt':roadNetworkBuilt,
  'provinceCrisisPending':provinceCrisisPending,'provinceCrisisResolved':provinceCrisisResolved,
  'publicFestivalHeld':publicFestivalHeld,'technologyLevels':technologyLevels,
  'marriageCount':marriageCount,'children':children,'spousePregnant':spousePregnant,
  'pregnancyStartDay':pregnancyStartDay,'lastLawReminderDay':lastLawReminderDay,
  'playerDetection':playerDetection,'playerIntrigue':playerIntrigue,
  'generatedPersonCounter':generatedPersonCounter,'rivalPlotActive':rivalPlotActive,
  'rivalPlotDiscovered':rivalPlotDiscovered,'rivalPlotter':rivalPlotter,
  'aiRealmRelations':aiRealmRelations.map((r)=>{'firstRealm':r.firstRealm,'secondRealm':r.secondRealm,'trust':r.trust,'grievance':r.grievance,'tradeUntilDay':r.tradeUntilDay,'nonAggressionUntilDay':r.nonAggressionUntilDay,'lastDecisionDay':r.lastDecisionDay,'lastAction':r.lastAction}).toList(),
  'aiWars':aiWars.map((w)=>{'id':w.id,'attacker':w.attacker,'defender':w.defender,'dispute':w.dispute,'startedDay':w.startedDay,'lastPhaseDay':w.lastPhaseDay,'phaseCount':w.phaseCount,'progress':w.progress,'attackerSupply':w.attackerSupply,'defenderSupply':w.defenderSupply,'attackerMorale':w.attackerMorale,'defenderMorale':w.defenderMorale,'attackerSupport':w.attackerSupport,'defenderSupport':w.defenderSupport,'attackerExhaustion':w.attackerExhaustion,'defenderExhaustion':w.defenderExhaustion,'status':w.status.name,'settlement':w.settlement,'truceUntilDay':w.truceUntilDay}).toList(),
  'aiRealms':aiRealms.map((r)=>{'id':r.id,'name':r.name,'region':r.region,'capital':r.capital,'ruler':r.ruler,'rulerTitle':r.rulerTitle,'treasury':r.treasury,'stability':r.stability,'food':r.food,'military':r.military,'ambition':r.ambition,'tradeLinks':r.tradeLinks,'grievance':r.grievance,'lastDecisionDay':r.lastDecisionDay,'lastAction':r.lastAction.name,'playerTrust':r.playerTrust,'playerGrievance':r.playerGrievance,'tradeTreatyUntilDay':r.tradeTreatyUntilDay,'nonAggressionUntilDay':r.nonAggressionUntilDay,'pendingDiplomaticOffer':r.pendingDiplomaticOffer,'pendingOfferExpiresDay':r.pendingOfferExpiresDay,'lastDiplomaticInitiativeDay':r.lastDiplomaticInitiativeDay,'lastAssessmentDay':r.lastAssessmentDay}).toList(),
  'empire':{
   'heldTitles':empire.heldTitles,'playerReligion':empire.playerReligion,
   'imperialPetitionFiled':empire.imperialPetitionFiled,'goldRequestFiled':empire.goldRequestFiled,
   'territories':empire.territories.map((t)=>{'id':t.id,'name':t.name,'city':t.city,'region':t.region,'ruler':t.ruler,'rulerTitle':t.rulerTitle,'ownerRealm':t.ownerRealm,'isImperialHolding':t.isImperialHolding,'population':t.population,'prosperity':t.prosperity,'publicSupport':t.publicSupport,'barracks':t.barracks,'trade':t.trade,'governance':t.governance,'military':t.military,'strategy':t.strategy,'religion':t.religion,'coinName':t.coinName,'lat':t.lat,'lon':t.lon}).toList(),
   'claims':empire.claims.map((c)=>{'id':c.id,'claimant':c.claimant,'target':c.target,'opponentRealm':c.opponentRealm,'scope':c.scope.name,'basis':c.basis,'filedDay':c.filedDay,'expiresDay':c.expiresDay,'meetingHeld':c.meetingHeld,'accepted':c.accepted,'resolved':c.resolved,'campaignStarted':c.campaignStarted}).toList(),
   'truces':empire.truces.map((t)=>{'firstRealm':t.firstRealm,'secondRealm':t.secondRealm,'endsOnDay':t.endsOnDay}).toList(),
   'heroes':empire.heroes.map((h)=>{'name':h.name,'speciality':h.speciality,'reputation':h.reputation,'hireCost':h.hireCost,'hired':h.hired}).toList(),
   'generals':empire.generals.map((g)=>{'name':g.name,'skill':g.skill,'armyGroups':g.armyGroups,'salary':g.salary}).toList(),
   'spies':empire.spies.map((s)=>{'name':s.name,'cover':s.cover,'skill':s.skill,'hired':s.hired}).toList(),
   'training':empire.training.map((t)=>{'name':t.name,'startedDay':t.startedDay,'durationDays':t.durationDays,'completed':t.completed}).toList(),
   'guildMembership':empire.guildMembership.map((k,v)=>MapEntry(k.name,v)),
   'joinedOrders':empire.joinedOrders.toList(),'activeExpeditions':empire.activeExpeditions.toList(),
   'relations':empire.relations.values.map((r)=>{'otherRealm':r.otherRealm,'loyalty':r.loyalty,'trust':r.trust,'respect':r.respect,'grievance':r.grievance}).toList(),
   'religions':empire.religions.map((r)=>{'id':r.id,'name':r.name,'family':r.family,'followers':r.followers,'tolerance':r.tolerance}).toList(),
  },
  'dynastyMembers':dynastyMembers.map((member)=>{'id':member.id,'name':member.name,'relationship':member.relationship,'culture':member.culture,'origin':member.origin,'age':member.age,'birthYear':member.birthYear,'biography':member.biography,'traits':member.traits,'parentIds':member.parentIds,'spouseIds':member.spouseIds,'isAlive':member.isAlive,'isDesignatedHeir':member.isDesignatedHeir,'isHistoricalRecord':member.isHistoricalRecord}).toList(),
  'people':people.map((p)=>{'name':p.name,'role':p.role,'rank':p.rank.name,'culture':p.culture,'origin':p.origin,'age':p.age,'birthYear':p.birthYear,'biography':p.biography,'traits':p.traits,'removedFromCourt':p.removedFromCourt,'stats':{'trust':p.stats.trust,'respect':p.stats.respect,'loyalty':p.stats.loyalty,'influence':p.stats.influence,'ambition':p.stats.ambition,'intrigue':p.stats.intrigue,'detection':p.stats.detection,'legitimacy':p.stats.legitimacy,'intelligence':p.stats.intelligence,'grievance':p.stats.grievance}}).toList(),
  'news':news.map((n)=>{'day':n.day,'title':n.title,'detail':n.detail,'category':n.category.name}).toList(),
  'wars':wars.map((w)=>{'attacker':w.attacker,'defender':w.defender,'city':w.city,'lat':w.lat,'lon':w.lon,'startedDay':w.startedDay,'progress':w.progress,'attackerStrength':w.attackerStrength,'defenderStrength':w.defenderStrength,'warExhaustion':w.warExhaustion,'supply':w.supply,'morale':w.morale,'warSupport':w.warSupport,'justification':w.justification,'claimId':w.claimId,'engagements':w.engagements,'settlement':w.settlement,'status':w.status.name,'truceSigned':w.truceSigned}).toList(),
  'throneClaims':throneClaims.map((c)=>{'claimant':c.claimant,'basis':c.basis,'support':c.support,'resolved':c.resolved}).toList(),
  'internalConflicts':internalConflicts.map((c)=>{'ruler':c.ruler,'challenger':c.challenger,'day':c.day,'resolved':c.resolved}).toList(),
  'covertPlots':covertPlots.map((p)=>{'id':p.id,'targetName':p.targetName,'startedDay':p.startedDay,'agentName':p.agentName,'resolved':p.resolved,'succeeded':p.succeeded,'sponsorExposed':p.sponsorExposed}).toList(),
 };

 factory PhaseFiveState.fromSaveData(Map<String,dynamic> data) {
  int n(dynamic v,[int fallback=0])=>v is num?v.toInt():fallback;
  bool b(dynamic v,[bool fallback=false])=>v is bool?v:fallback;
  String s(dynamic v,[String fallback=''])=>v is String?v:fallback;
  Map<String,dynamic> m(dynamic v)=>v is Map<String,dynamic>?v:<String,dynamic>{};
  List<dynamic> l(dynamic v)=>v is List?v:<dynamic>[];
  T en<T extends Enum>(List<T> values,dynamic value,T fallback)=>values.firstWhere((e)=>e.name==value,orElse:()=>fallback);
  final state=PhaseFiveState(
   day:n(data['day'],1),speed:0,lawsLastReviewedDay:n(data['lawsLastReviewedDay'],1),
   playerName:s(data['playerName'],'New Ruler'),startingPolity:s(data['startingPolity'],'Oyo polity'),
   playerRole:s(data['playerRole'],'Ruler'),playerBackground:s(data['playerBackground'],'Administrative household'),
   playerAmbition:s(data['playerAmbition'],'Earn trust through service'),
   enableStewardshipCampaign:b(data['enableStewardshipCampaign']),
  );
  state.speed=0; // Always resume paused; never let offline time advance unexpectedly.
  state.treasury=n(data['treasury'],120);state.food=n(data['food'],90);
  state.knowledge=n(data['knowledge'],12);state.stability=n(data['stability'],68);
  state.activeTradeAgreements=n(data['activeTradeAgreements']);state.activeMilitaryPacts=n(data['activeMilitaryPacts']);
  state.campaignOutcome=en(CampaignOutcome.values,data['campaignOutcome'],CampaignOutcome.active);
  state.campaignOutcomeReason=data['campaignOutcomeReason'] is String? data['campaignOutcomeReason'] as String : null;
  state.beninCraftCommissionsCompleted=n(data['beninCraftCommissionsCompleted']);state.beninGuildCompactEstablished=b(data['beninGuildCompactEstablished']);state.beninTradeCharterEstablished=b(data['beninTradeCharterEstablished']);state.beninTradeTreatySecured=b(data['beninTradeTreatySecured']);state.beninCourtQuestionPending=b(data['beninCourtQuestionPending']);state.beninCourtQuestionResolved=b(data['beninCourtQuestionResolved']);state.beninCourtConfidence=n(data['beninCourtConfidence'],58);state.beninLastAudienceDay=n(data['beninLastAudienceDay'],-1000);
  state.developmentProjectsCompleted=n(data['developmentProjectsCompleted']);
  state.foodProductionBonus=n(data['foodProductionBonus'],2);state.starvationMonths=n(data['starvationMonths']);
  state.granaryBuilt=b(data['granaryBuilt']);state.marketCharterEstablished=b(data['marketCharterEstablished']);
  state.roadNetworkBuilt=b(data['roadNetworkBuilt']);state.provinceCrisisPending=b(data['provinceCrisisPending']);
  state.provinceCrisisResolved=b(data['provinceCrisisResolved']);state.publicFestivalHeld=b(data['publicFestivalHeld']);
  for(final entry in m(data['technologyLevels']).entries){if(state.technologyLevels.containsKey(entry.key))state.technologyLevels[entry.key]=n(entry.value);}
  state.marriageCount=n(data['marriageCount']);state.children=n(data['children']);
  state.spousePregnant=b(data['spousePregnant']);state.pregnancyStartDay=data['pregnancyStartDay'] is num?n(data['pregnancyStartDay']):null;
  state.lastLawReminderDay=data['lastLawReminderDay'] is num?n(data['lastLawReminderDay']):null;
  state.playerDetection=n(data['playerDetection'],24);state.playerIntrigue=n(data['playerIntrigue'],45);
  state.generatedPersonCounter=n(data['generatedPersonCounter'],4);state.rivalPlotActive=b(data['rivalPlotActive']);
  state.rivalPlotDiscovered=b(data['rivalPlotDiscovered']);state.rivalPlotter=s(data['rivalPlotter'],'Adeyemi Akinyemi');
  final savedAi=l(data['aiRealms']);if(savedAi.isNotEmpty){state.aiRealms.clear();for(final raw in savedAi){final r=m(raw);state.aiRealms.add(AiRealmState(id:s(r['id']),name:s(r['name']),region:s(r['region']),capital:s(r['capital']),ruler:s(r['ruler']),rulerTitle:s(r['rulerTitle']),treasury:n(r['treasury']),stability:n(r['stability']),food:n(r['food']),military:n(r['military']),ambition:n(r['ambition']),tradeLinks:n(r['tradeLinks']),grievance:n(r['grievance']),lastDecisionDay:n(r['lastDecisionDay'],1),lastAction:en(AiPolicyAction.values,r['lastAction'],AiPolicyAction.consolidate),playerTrust:n(r['playerTrust'],50),playerGrievance:n(r['playerGrievance']),tradeTreatyUntilDay:n(r['tradeTreatyUntilDay']),nonAggressionUntilDay:n(r['nonAggressionUntilDay']),pendingDiplomaticOffer:s(r['pendingDiplomaticOffer']),pendingOfferExpiresDay:n(r['pendingOfferExpiresDay']),lastDiplomaticInitiativeDay:n(r['lastDiplomaticInitiativeDay']),lastAssessmentDay:n(r['lastAssessmentDay'])));}}
  final savedAiRelations=l(data['aiRealmRelations']);
  if(savedAiRelations.isNotEmpty){state.aiRealmRelations.clear();for(final raw in savedAiRelations){final r=m(raw);state.aiRealmRelations.add(AiRealmRelation(firstRealm:s(r['firstRealm']),secondRealm:s(r['secondRealm']),trust:n(r['trust'],50),grievance:n(r['grievance']),tradeUntilDay:n(r['tradeUntilDay']),nonAggressionUntilDay:n(r['nonAggressionUntilDay']),lastDecisionDay:n(r['lastDecisionDay'],1),lastAction:s(r['lastAction'],'Unformed relationship')));}}
  state.aiWars.clear();
  for(final raw in l(data['aiWars'])){
   final w=m(raw);
   state.aiWars.add(AiWarRecord(
    id:s(w['id']),attacker:s(w['attacker']),defender:s(w['defender']),
    dispute:s(w['dispute']),startedDay:n(w['startedDay'],1),
    lastPhaseDay:n(w['lastPhaseDay']),phaseCount:n(w['phaseCount']),
    progress:n(w['progress'],50),attackerSupply:n(w['attackerSupply'],75),
    defenderSupply:n(w['defenderSupply'],75),attackerMorale:n(w['attackerMorale'],65),
    defenderMorale:n(w['defenderMorale'],65),attackerSupport:n(w['attackerSupport'],65),
    defenderSupport:n(w['defenderSupport'],65),attackerExhaustion:n(w['attackerExhaustion']),
    defenderExhaustion:n(w['defenderExhaustion']),
    status:en(AiWarStatus.values,w['status'],AiWarStatus.active),
    settlement:s(w['settlement'],'Unresolved'),truceUntilDay:n(w['truceUntilDay']),
   ));
  }
  final em=m(data['empire']);
  state.empire.heldTitles=n(em['heldTitles'],1);state.empire.playerReligion=s(em['playerReligion'],'Yoruba traditional religion');
  state.empire.imperialPetitionFiled=b(em['imperialPetitionFiled']);state.empire.goldRequestFiled=b(em['goldRequestFiled']);
  final territoryData=l(em['territories']);
  if(territoryData.isNotEmpty){state.empire.territories.clear();for(final raw in territoryData){final t=m(raw);state.empire.territories.add(RulingTerritory(id:s(t['id']),name:s(t['name']),city:s(t['city']),region:s(t['region']),ruler:s(t['ruler']),rulerTitle:s(t['rulerTitle']),ownerRealm:t['ownerRealm'] is String ? t['ownerRealm'] as String : null,isImperialHolding:b(t['isImperialHolding']),population:n(t['population']),prosperity:n(t['prosperity']),publicSupport:n(t['publicSupport']),barracks:n(t['barracks']),trade:n(t['trade']),governance:n(t['governance']),military:n(t['military']),strategy:n(t['strategy']),religion:s(t['religion']),coinName:s(t['coinName']),lat:(t['lat'] as num?)?.toDouble()??0,lon:(t['lon'] as num?)?.toDouble()??0));}}
  state.empire.claims.clear();for(final raw in l(em['claims'])){final c=m(raw);state.empire.claims.add(PoliticalClaim(id:s(c['id']),claimant:s(c['claimant']),target:s(c['target']),opponentRealm:s(c['opponentRealm']),scope:en(ClaimScope.values,c['scope'],ClaimScope.city),basis:s(c['basis']),filedDay:n(c['filedDay']),expiresDay:n(c['expiresDay']),meetingHeld:b(c['meetingHeld']),accepted:b(c['accepted']),resolved:b(c['resolved']),campaignStarted:b(c['campaignStarted'])));}
  state.empire.truces.clear();for(final raw in l(em['truces'])){final t=m(raw);state.empire.truces.add(CampaignTruce(firstRealm:s(t['firstRealm']),secondRealm:s(t['secondRealm']),endsOnDay:n(t['endsOnDay'])));}
  state.empire.heroes.clear();for(final raw in l(em['heroes'])){final h=m(raw);state.empire.heroes.add(HeroRecord(name:s(h['name']),speciality:s(h['speciality']),reputation:n(h['reputation']),hireCost:n(h['hireCost']),hired:b(h['hired'])));}
  state.empire.generals.clear();for(final raw in l(em['generals'])){final g=m(raw);state.empire.generals.add(GeneralRecord(name:s(g['name']),skill:n(g['skill']),armyGroups:n(g['armyGroups']),salary:n(g['salary'])));}
  state.empire.spies.clear();for(final raw in l(em['spies'])){final p=m(raw);state.empire.spies.add(SpyAgent(name:s(p['name']),cover:s(p['cover']),skill:n(p['skill']),hired:b(p['hired'])));}
  state.empire.training.clear();for(final raw in l(em['training'])){final t=m(raw);state.empire.training.add(ArmyTraining(name:s(t['name']),startedDay:n(t['startedDay']),durationDays:n(t['durationDays']),completed:b(t['completed'])));}
  for(final entry in m(em['guildMembership']).entries){final kind=GuildKind.values.where((g)=>g.name==entry.key).firstOrNull;if(kind!=null)state.empire.guildMembership[kind]=b(entry.value);}
  state.empire.joinedOrders.addAll(l(em['joinedOrders']).whereType<String>());
  state.empire.activeExpeditions.addAll(l(em['activeExpeditions']).whereType<String>());
  state.empire.relations.clear();for(final raw in l(em['relations'])){final r=m(raw);final relation=RealmRelation(otherRealm:s(r['otherRealm']),loyalty:n(r['loyalty'],55),trust:n(r['trust'],50),respect:n(r['respect'],50),grievance:n(r['grievance']));state.empire.relations[relation.otherRealm]=relation;}
  final savedReligions=l(em['religions']);if(savedReligions.isNotEmpty){state.empire.religions.clear();for(final raw in savedReligions){final r=m(raw);state.empire.religions.add(ReligionProfile(id:s(r['id']),name:s(r['name']),family:s(r['family']),followers:n(r['followers']),tolerance:n(r['tolerance'],50)));}}
  state.people.clear();for(final raw in l(data['people'])){final p=m(raw),st=m(p['stats']);final stats=CharacterStats(trust:n(st['trust'],50),respect:n(st['respect'],50),loyalty:n(st['loyalty'],50),influence:n(st['influence'],20),ambition:n(st['ambition'],35),intrigue:n(st['intrigue'],20),detection:n(st['detection'],20),legitimacy:n(st['legitimacy'],20),intelligence:n(st['intelligence'],40),grievance:n(st['grievance']));final person=WorldPerson(name:s(p['name']),role:s(p['role']),rank:en(PoliticalRank.values,p['rank'],PoliticalRank.subject),culture:s(p['culture'],'yoruba'),origin:s(p['origin']),age:n(p['age'],30),birthYear:n(p['birthYear'],1470),biography:s(p['biography']),traits:l(p['traits']).whereType<String>().toList(),stats:stats);person.removedFromCourt=b(p['removedFromCourt']);state.people.add(person);}
  final savedDynasty=l(data['dynastyMembers']);
  if(savedDynasty.isNotEmpty){
   state.dynastyMembers.clear();
   for(final raw in savedDynasty){
    final member=m(raw);
    state.dynastyMembers.add(DynastyMember(
     id:s(member['id']),name:s(member['name']),relationship:s(member['relationship'],'Relative'),
     culture:s(member['culture'],'yoruba'),origin:s(member['origin'],state.startingPolity),
     age:member['age'] is num?n(member['age']):null,
     birthYear:member['birthYear'] is num?n(member['birthYear']):null,
     biography:s(member['biography']),traits:l(member['traits']).whereType<String>().toList(),
     parentIds:l(member['parentIds']).whereType<String>().toList(),
     spouseIds:l(member['spouseIds']).whereType<String>().toList(),
     isAlive:b(member['isAlive'],true),isDesignatedHeir:b(member['isDesignatedHeir']),
     isHistoricalRecord:b(member['isHistoricalRecord']),
    ));
   }
   if(!state.dynastyMembers.any((member)=>member.id=='player-ruler'))state._seedPlayerDynasty();
  }
  state.news.clear();for(final raw in l(data['news'])){final x=m(raw);state.news.add(WorldNews(n(x['day']),s(x['title']),s(x['detail']),en(NewsCategory.values,x['category'],NewsCategory.politics)));}
  state.wars.clear();for(final raw in l(data['wars'])){final w=m(raw);final war=WarCampaign(attacker:s(w['attacker']),defender:s(w['defender']),city:s(w['city']),lat:(w['lat'] as num?)?.toDouble()??0,lon:(w['lon'] as num?)?.toDouble()??0,startedDay:n(w['startedDay'],1),progress:n(w['progress']),attackerStrength:n(w['attackerStrength'],50),defenderStrength:n(w['defenderStrength'],50),warExhaustion:n(w['warExhaustion']),status:en(WarStatus.values,w['status'],WarStatus.active),truceSigned:b(w['truceSigned']),supply:n(w['supply'],70),morale:n(w['morale'],65),warSupport:n(w['warSupport'],60),justification:s(w['justification'],'Approved political claim'),claimId:w['claimId'] is String?w['claimId'] as String:null,engagements:n(w['engagements']),settlement:s(w['settlement'],'Unresolved'));state.wars.add(war);}
  state.throneClaims.clear();for(final raw in l(data['throneClaims'])){final c=m(raw);final claim=ThroneClaim(claimant:s(c['claimant']),basis:s(c['basis']),support:n(c['support']));claim.resolved=b(c['resolved']);state.throneClaims.add(claim);}
  state.internalConflicts.clear();for(final raw in l(data['internalConflicts'])){final c=m(raw);final conflict=InternalConflictRecord(ruler:s(c['ruler']),challenger:s(c['challenger']),day:n(c['day']));conflict.resolved=b(c['resolved']);state.internalConflicts.add(conflict);}
  state.covertPlots.clear();for(final raw in l(data['covertPlots'])){final p=m(raw);final plot=CovertPlotRecord(id:s(p['id']),targetName:s(p['targetName']),startedDay:n(p['startedDay']));plot.agentName=p['agentName'] is String ? p['agentName'] as String : null;plot.resolved=b(p['resolved']);plot.succeeded=b(p['succeeded']);plot.sponsorExposed=b(p['sponsorExposed']);state.covertPlots.add(plot);}
  return state;
 }

 void record(String title,String detail,NewsCategory category){news.insert(0,WorldNews(day,title,detail,category));}
}

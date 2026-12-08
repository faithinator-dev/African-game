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
class WarCampaign {
 WarCampaign({required this.attacker,required this.defender,required this.city,required this.lat,required this.lon});
 final String attacker,defender,city; final double lat,lon; bool truceSigned=false;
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
class PhaseFiveState {
 PhaseFiveState({this.day=1,this.speed=0,this.lawsLastReviewedDay=1,this.playerName='New Ruler',this.startingPolity='Oyo polity',this.playerRole='Ruler',this.playerBackground='Administrative household',this.playerAmbition='Earn trust through service',this.enableStewardshipCampaign=false}) : empire=EmpireSystems(playerRealm:startingPolity,playerRole:playerRole,playerName:playerName) { _applyStartingBackground(); }
 int day,speed,lawsLastReviewedDay;
 final String playerName,startingPolity,playerRole,playerBackground,playerAmbition;
 final bool enableStewardshipCampaign;
 final EmpireSystems empire;
 int activeTradeAgreements=0,activeMilitaryPacts=0;
 int treasury=120,food=90,knowledge=12,stability=68;
 static const int campaignDeadlineDay=1096;
 CampaignOutcome campaignOutcome=CampaignOutcome.active;
 String? campaignOutcomeReason;
 int developmentProjectsCompleted=0,foodProductionBonus=2,starvationMonths=0;
 bool granaryBuilt=false,marketCharterEstablished=false,roadNetworkBuilt=false;
 bool provinceCrisisPending=false,provinceCrisisResolved=false,publicFestivalHeld=false;
 int get daysRemaining=>(campaignDeadlineDay-day).clamp(0,campaignDeadlineDay);
 int get completedObjectives=>campaignObjectives.where((o)=>o.completed).length;
 List<CampaignObjective> get campaignObjectives=>[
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
   treasury+=empire.totalCoinYield*30;
   food=(food-6+foodProductionBonus).clamp(0,999).toInt();
   final subordinate=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;
   if(subordinate!=null){if(stability>=65&&empire.publicSupport>=60){subordinate.stats.loyalty=(subordinate.stats.loyalty+1).clamp(0,100);}else{subordinate.stats.loyalty=(subordinate.stats.loyalty-1).clamp(0,100);}}
   if(food==0){starvationMonths++;stability=(stability-8).clamp(0,100);_adjustPublicSupport(-4);record('Food shortage','Food reserves are exhausted. Public confidence and stability are falling.',NewsCategory.economy);}
   else if(food<20){stability=(stability-3).clamp(0,100);_adjustPublicSupport(-1);record('Food reserves running low','The court is warned that food supplies need attention.',NewsCategory.economy);}else{starvationMonths=0;}
   if(provinceCrisisPending){stability=(stability-1).clamp(0,100);record('Provincial pressure continues','The provincial delegation is still waiting for the court to answer its request.',NewsCategory.politics);}
   if(enableStewardshipCampaign&&starvationMonths>=3){_finishCampaign(CampaignOutcome.defeat,'The realm could not recover from prolonged food shortages.');}
  }
  if(day==30){
   final claimant=people.where((p)=>p.rank==PoliticalRank.king&&!p.removedFromCourt).firstOrNull;
   if(claimant!=null&&claimant.stats.loyalty<45&&claimant.stats.ambition>=65&&claimant.stats.influence>=70&&claimant.stats.legitimacy>=60&&!throneClaims.any((claim)=>claim.claimant==claimant.name)){raiseThroneClaim(claimant.name,'ambition amid declining royal loyalty',claimant.stats.influence);}
  }
  if(enableStewardshipCampaign&&day==90&&!provinceCrisisResolved&&!provinceCrisisPending){provinceCrisisPending=true;record('Provincial authority crisis','The provincial delegation has renewed its request for greater local authority. The court must decide whether to recognise its request or reject it.',NewsCategory.politics);}
  if(lawReviewDue&&day-lawsLastReviewedDay==1460){lastLawReminderDay=day;news.insert(0,WorldNews(day,'Four-year law review due','The council calendar calls for a review of laws and institutions.',NewsCategory.politics));}
  if(spousePregnant&&pregnancyStartDay!=null&&day-pregnancyStartDay!>=280){spousePregnant=false;pregnancyStartDay=null;children++;news.insert(0,WorldNews(day,'A child is born','A new member joins the household and may later enter the succession record.',NewsCategory.family));}
  _evaluateCampaign();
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
  if(campaignObjectives.every((o)=>o.completed)){_finishCampaign(CampaignOutcome.victory,'You secured public confidence, strengthened the court, invested in the realm, opened trade and settled the provincial question.');return;}
  if(day>=campaignDeadlineDay){_finishCampaign(CampaignOutcome.defeat,'The three-year stewardship deadline passed before all campaign objectives were completed.');}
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
 void announcePregnancy(){spousePregnant=true;pregnancyStartDay=day;news.insert(0,WorldNews(day,'Pregnancy announced','The royal household records an expected child.',NewsCategory.family));}
 void recordMarriage(){marriageCount++;news.insert(0,WorldNews(day,'Marriage recorded','A marriage strengthens a family connection and may affect dynastic relationships.',NewsCategory.family));}
 void reviewLaws(){lawsLastReviewedDay=day;stability=(stability+3).clamp(0,100);news.insert(0,WorldNews(day,'Laws reviewed','The ruler and council have completed the scheduled law review.',NewsCategory.politics));}
 bool signTrade(){if(activeTradeAgreements>=2)return false;activeTradeAgreements++;return true;}
 bool signMilitaryPact(){if(activeMilitaryPacts>=1)return false;activeMilitaryPacts++;return true;}
 void generateRivalPlot(){rivalPlotActive=true;rivalPlotDiscovered=false;record('Court rumours','An unidentified political scheme may be developing, but there is not enough evidence to name anyone.',NewsCategory.intrigue);}
 bool investigatePlot(){if(!rivalPlotActive||rivalPlotDiscovered)return rivalPlotDiscovered;final rival=people.firstWhere((p)=>p.name==rivalPlotter);if(playerDetection+10>=rival.stats.intrigue){rivalPlotDiscovered=true;record('Political scheme exposed','Evidence points to $rivalPlotter. Trust and loyalty in the court require attention.',NewsCategory.intrigue);return true;}record('Investigation inconclusive','Your intelligence network has not gathered enough reliable information.',NewsCategory.intrigue);return false;}
 bool startCovertPlot(String targetName){if(!(empire.guildMembership[GuildKind.spyNetwork]??false)||covertPlots.any((p)=>!p.resolved)||!people.any((p)=>p.name==targetName&&!p.removedFromCourt))return false;covertPlots.add(CovertPlotRecord(id:'plot-$day-${covertPlots.length+1}',targetName:targetName,startedDay:day));record('High-risk court plot prepared','A covert political plot against $targetName has been opened. Its details remain abstract and its outcome depends on skills and detection.',NewsCategory.intrigue);return true;}
 bool hireCovertAgent(String plotId){final plot=covertPlots.where((p)=>p.id==plotId).firstOrNull;if(plot==null||plot.resolved||plot.agentName!=null||treasury<80)return false;final name=WorldNameRegistry.fullNameFor('yoruba',120+empire.spies.length);if(!empire.hireSpy(name,'Confidential retainer',45))return false;treasury-=80;plot.agentName=name;record('Covert agent recruited','A specialist has been assigned to the active court plot.',NewsCategory.intrigue);return true;}
 bool resolveCovertPlot(String plotId){final plot=covertPlots.where((p)=>p.id==plotId).firstOrNull;if(plot==null||plot.resolved||plot.agentName==null)return false;final target=people.where((p)=>p.name==plot.targetName).firstOrNull;final agent=empire.spies.where((p)=>p.name==plot.agentName).firstOrNull;if(target==null||agent==null)return false;final detection=target.stats.detection+target.stats.intrigue~/2;final plotScore=playerIntrigue+agent.skill;plot.resolved=true;if(plotScore>=detection+10){plot.succeeded=true;target.removedFromCourt=true;record('Court plot succeeded','${target.name} has been removed from the political stage. Succession, alliances and court influence may change.',NewsCategory.intrigue);return true;}plot.sponsorExposed=detection>=plotScore;if(plot.sponsorExposed){target.stats.trust=(target.stats.trust-20).clamp(0,100);target.stats.loyalty=(target.stats.loyalty-15).clamp(0,100);target.stats.grievance=(target.stats.grievance+20).clamp(0,100);}record('Court plot failed',plot.sponsorExposed?'${target.name} discovered the plot and suspects your involvement. Trust and loyalty have fallen.':'The plot failed, but its sponsor remains uncertain.',NewsCategory.intrigue);return false;}
 void startCampaign(HistoricalState state){wars.add(WarCampaign(attacker:startingPolity,defender:'Neighbouring polity',city:'Frontier settlement',lat:state.lat,lon:state.lon));record('War campaign begins','A fictional campaign is underway between $startingPolity and a neighbouring polity. The frontier settlement is marked on the map.',NewsCategory.war);}
 bool startInternalConflict(){final ruler=people.firstWhere((p)=>p.rank==PoliticalRank.king);if(ruler.stats.loyalty>=45||ruler.stats.influence<60||internalConflicts.any((c)=>!c.resolved))return false;internalConflicts.add(InternalConflictRecord(ruler:ruler.name,challenger:playerName,day:day));stability=(stability-6).clamp(0,100);record('Internal ruler conflict','A political and military command dispute has broken out between the court and ${ruler.name}.',NewsCategory.war);return true;}
 void settleInternalConflict({required bool negotiated}){final conflict=internalConflicts.where((c)=>!c.resolved).firstOrNull;if(conflict==null)return;conflict.resolved=true;stability=(stability+(negotiated?5:-4)).clamp(0,100);record(negotiated?'Internal dispute settled':'Internal dispute suppressed',negotiated?'The ruler and challenger reached a political settlement.':'The dispute was contained, but grievances remain.',NewsCategory.politics);}
 void raiseThroneClaim(String claimant,String basis,int support){throneClaims.add(ThroneClaim(claimant:claimant,basis:basis,support:support.clamp(0,100)));stability=(stability-8).clamp(0,100);record('A throne claim is raised','$claimant has presented a $basis claim. Political recognition and support remain contested.',NewsCategory.politics);}
 PoliticalClaim? filePoliticalClaim({required String target,required String opponentRealm,required ClaimScope scope,required String basis})=>empire.fileClaim(id:'claim-$day-${empire.claims.length+1}',target:target,opponentRealm:opponentRealm,scope:scope,basis:basis,day:day);
 bool holdPoliticalMeeting(String id)=>empire.holdClaimMeeting(id,day);
 bool resolvePoliticalClaim(String id,{required bool accepted})=>empire.resolveClaim(id,accepted:accepted,day:day);
 bool launchClaimedCampaign(String id){final claim=empire.claims.where((c)=>c.id==id).firstOrNull;if(claim==null)return false;if(day<empire.truceEndDay(claim.opponentRealm))return false;final launched=empire.canLaunchClaimedCampaign(id,day:day);if(launched){final target=empire.territories.where((t)=>t.id==claim.target||t.name==claim.target||t.city==claim.target).firstOrNull;final city=target?.city??claim.target;final point=historicalStates1500.first;wars.add(WarCampaign(attacker:startingPolity,defender:claim.opponentRealm,city:city,lat:target?.lat??point.lat,lon:target?.lon??point.lon));record('Claim campaign begins','A campaign has begun over ${claim.label.toLowerCase()}: ${claim.target}.',NewsCategory.war);}return launched;}
 void concludeCampaignWithTruce(String otherRealm){for(final war in wars){war.truceSigned=true;}empire.recordCampaignPeace(otherRealm,day);record('Three-year truce signed','A three-year truce is now in effect with $otherRealm. New claims may be prepared, but campaigns must wait until it ends.',NewsCategory.diplomacy);}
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
 void record(String title,String detail,NewsCategory category){news.insert(0,WorldNews(day,title,detail,category));}
}

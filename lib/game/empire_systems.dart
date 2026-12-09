/// Core political, economic, religious and military records for the living-world simulation.
/// These are simulation structures; historical starting data must be separately sourced.
enum ClaimStatus { prepared, heard, accepted, rejected, expired, campaignStarted }
enum ClaimScope { city, rulingTerritory }
enum GuildKind { orders, ancientOnes, guildHall, tradeCaravan, witchCircle, forge, spyNetwork }

class RealmRelation {
  RealmRelation({required this.otherRealm, this.loyalty=55, this.trust=50, this.respect=50, this.grievance=0});
  final String otherRealm;
  int loyalty, trust, respect, grievance;
  int get stability => ((loyalty + trust + respect) ~/ 3 - grievance ~/ 3).clamp(0, 100);
}

class RulingTerritory {
  RulingTerritory({
    required this.id, required this.name, required this.city, required this.region,
    required this.ruler, required this.rulerTitle, this.ownerRealm, this.isImperialHolding=false,
    this.population=12000, this.prosperity=50, this.publicSupport=55, this.barracks=1,
    this.trade=45, this.governance=45, this.military=35, this.strategy=40,
    this.religion='Local traditions', this.coinName='Local coin', this.lat=8.95,this.lon=3.55,
  });
  final String id, name, city, region, rulerTitle;
  String ruler;
  String? ownerRealm;
  bool isImperialHolding;
  int population, prosperity, publicSupport, barracks, trade, governance, military, strategy;
  String religion, coinName;
  double lat,lon;
  int get dailyCoinYield => ((prosperity * publicSupport * population) / 25000000).round().clamp(1, 500).toInt();
  int get garrisonCapacity => barracks * 250;
  int get militaryScore => (military + strategy + barracks * 4).clamp(0, 100);
}

class PoliticalClaim {
  PoliticalClaim({
    required this.id, required this.claimant, required this.target, required this.opponentRealm, required this.scope,
    required this.basis, required this.filedDay, required this.expiresDay,
    this.meetingHeld=false, this.accepted=false, this.resolved=false, this.campaignStarted=false,
  });
  final String id, claimant, target, opponentRealm, basis;
  final ClaimScope scope;
  final int filedDay, expiresDay;
  bool meetingHeld, accepted, resolved, campaignStarted;
  String get label => scope == ClaimScope.city ? 'City claim' : 'Ruling-territory claim';
}

class CampaignTruce {
  CampaignTruce({required this.firstRealm, required this.secondRealm, required this.endsOnDay});
  final String firstRealm, secondRealm;
  final int endsOnDay;
  bool appliesTo(String a, String b) =>
      (firstRealm == a && secondRealm == b) || (firstRealm == b && secondRealm == a);
}

class ReligionProfile {
  ReligionProfile({required this.id, required this.name, required this.family, this.followers=0, this.tolerance=50});
  final String id, name, family;
  int followers, tolerance;
}

class HeroRecord {
  HeroRecord({required this.name, required this.speciality, required this.reputation, this.hireCost=80, this.hired=false});
  final String name, speciality;
  final int reputation, hireCost;
  bool hired;
}

class GeneralRecord {
  GeneralRecord({required this.name, required this.skill, this.armyGroups=1, this.salary=12});
  final String name;
  int skill, armyGroups, salary;
}

class ArmyTraining {
  ArmyTraining({required this.name, required this.startedDay, required this.durationDays, this.completed=false});
  final String name;
  final int startedDay, durationDays;
  bool completed;
  int get yearsRequired => (durationDays / 365).round();
}

class SpyAgent {
  SpyAgent({required this.name, required this.cover, required this.skill, this.hired=true});
  final String name, cover;
  int skill;
  bool hired;
}

class CityLeaderboardEntry {
  const CityLeaderboardEntry({required this.city, required this.realm, required this.trade, required this.governance, required this.military, required this.strategy});
  final String city, realm;
  final int trade, governance, military, strategy;
  int get overall => (trade + governance + military + strategy) ~/ 4;
}

class EmpireSystems {
  EmpireSystems({required this.playerRealm, required this.playerRole, this.playerName='New Ruler'}) {
    if(playerRealm.toLowerCase().contains('benin')){territories.addAll([RulingTerritory(id:'benin-city-core',name:'Benin City · Royal and civic core',city:'Benin City',region:'Edo country',ruler:playerName,rulerTitle:'Oba',ownerRealm:playerRealm,isImperialHolding:true,prosperity:66,publicSupport:64,barracks:2,trade:68,governance:72,military:55,strategy:58,religion:'Edo traditional religion',coinName:'Royal market dues',lat:6.34,lon:5.62),RulingTerritory(id:'benin-market-quarter',name:'City market quarter · simulation district',city:'Benin City market quarter',region:'Edo country',ruler:'Market representatives',rulerTitle:'Civic delegation',ownerRealm:playerRealm,prosperity:58,publicSupport:59,barracks:0,trade:74,governance:54,military:20,strategy:35,religion:'Edo traditional religion',coinName:'Market dues',lat:6.35,lon:5.63)]);}else{territories.addAll([
      RulingTerritory(id:'oyo-capital',name:'Oyo central territory',city:'Oyo-Ile region',region:'West Africa',ruler:playerRole == 'Ruler' ? playerName : 'Onigbogi',rulerTitle:'Alaafin',ownerRealm:playerRealm,isImperialHolding:playerRole.toLowerCase().contains('emperor') || playerRole == 'Ruler',prosperity:62,publicSupport:68,barracks:3,trade:72,governance:66,military:65,strategy:71,religion:'Yoruba traditional religion',coinName:'Local market coin',lat:8.95,lon:3.55),
      RulingTerritory(id:'river-city',name:'River market district',city:'River market',region:'West Africa',ruler:'Morenike Ogundipe',rulerTitle:'Council',ownerRealm:playerRealm,prosperity:75,publicSupport:61,barracks:1,trade:88,governance:58,military:32,strategy:44,religion:'Local traditions',coinName:'Market coin',lat:7.8,lon:4.2),
      RulingTerritory(id:'frontier-town',name:'Frontier town',city:'Frontier town',region:'West Africa',ruler:'Adeyemi Akinyemi',rulerTitle:'King',ownerRealm:playerRealm,prosperity:48,publicSupport:42,barracks:2,trade:39,governance:46,military:70,strategy:76,religion:'Local traditions',coinName:'Town coin',lat:9.6,lon:2.1),
    ]);}
    religions.addAll([
      ReligionProfile(id:'yoruba-traditions',name:'Yoruba traditional religion',family:'Indigenous traditions',followers:playerRealm.toLowerCase().contains('benin')?0:68000),
      ReligionProfile(id:'edo-traditions',name:'Edo traditional religion',family:'Indigenous traditions',followers:playerRealm.toLowerCase().contains('benin')?68000:0),
      ReligionProfile(id:'islam',name:'Islam',family:'Abrahamic',followers:24000),
      ReligionProfile(id:'christianity',name:'Christianity',family:'Abrahamic',followers:8000),
      ReligionProfile(id:'local-traditions',name:'Local traditions',family:'Indigenous traditions',followers:12000),
      ReligionProfile(id:'hindu',name:'Hindu traditions',family:'Dharmic',followers:0),
      ReligionProfile(id:'buddhist',name:'Buddhist traditions',family:'Dharmic',followers:0),
      ReligionProfile(id:'judaism',name:'Judaism',family:'Abrahamic',followers:0),
      ReligionProfile(id:'jainism',name:'Jain traditions',family:'Dharmic',followers:0),
      ReligionProfile(id:'sikhism',name:'Sikh traditions',family:'Dharmic',followers:0),
      ReligionProfile(id:'zoroastrian',name:'Zoroastrianism',family:'Iranian religious tradition',followers:0),
      ReligionProfile(id:'confucian',name:'Confucian traditions',family:'East Asian traditions',followers:0),
      ReligionProfile(id:'taoist',name:'Daoist traditions',family:'East Asian traditions',followers:0),
      ReligionProfile(id:'shinto',name:'Shinto',family:'Japanese traditions',followers:0),
      ReligionProfile(id:'aztec',name:'Mexica religious traditions',family:'Mesoamerican traditions',followers:0),
      ReligionProfile(id:'inca',name:'Inca religious traditions',family:'Andean traditions',followers:0),
    ]);
    heroes.addAll([
      HeroRecord(name:'Aderonke Afolayan',speciality:'Exploration',reputation:78,hireCost:95),
      HeroRecord(name:'Morenike Afolayan',speciality:'Trade and negotiation',reputation:83,hireCost:110),
      HeroRecord(name:'Babatunde Balogun',speciality:'Military planning',reputation:88,hireCost:145),
    ]);
    generals.addAll([
      GeneralRecord(name:'Kehinde Akinyemi',skill:62,armyGroups:1),
    ]);
    spies.addAll([
      SpyAgent(name:'Durojaiye Ogundipe',cover:'Travelling merchant',skill:42),
    ]);
    if(playerRealm.toLowerCase().contains('benin')){cityLeaderboard.addAll([
      const CityLeaderboardEntry(city:'Benin City',realm:'Kingdom of Benin',trade:74,governance:72,military:55,strategy:58),
      const CityLeaderboardEntry(city:'Benin City market quarter',realm:'Kingdom of Benin',trade:82,governance:54,military:20,strategy:35),
    ]);}else{cityLeaderboard.addAll([
      const CityLeaderboardEntry(city:'River market',realm:'Player realm',trade:88,governance:58,military:32,strategy:44),
      const CityLeaderboardEntry(city:'Oyo-Ile region',realm:'Player realm',trade:72,governance:66,military:65,strategy:71),
      const CityLeaderboardEntry(city:'Frontier town',realm:'Player realm',trade:39,governance:46,military:70,strategy:76),
    ]);}
  }

  final String playerRealm, playerRole, playerName;
  final List<RulingTerritory> territories=[];
  final List<PoliticalClaim> claims=[];
  final List<CampaignTruce> truces=[];
  final List<ReligionProfile> religions=[];
  final List<HeroRecord> heroes=[];
  final List<GeneralRecord> generals=[];
  final List<SpyAgent> spies=[];
  final List<ArmyTraining> training=[];
  final List<CityLeaderboardEntry> cityLeaderboard=[];
  final Map<String,RealmRelation> relations={};
  final Map<String,int> subordinateRulerCounts={'Imperial court':3,'Provincial King':1};
  final Map<GuildKind,bool> guildMembership={for (final g in GuildKind.values) g:false};
  final Set<String> joinedOrders={};
  final Set<String> activeExpeditions={};
  int heldTitles=1;
  String playerReligion='Yoruba traditional religion';
  bool imperialPetitionFiled=false;
  bool goldRequestFiled=false;
  int get totalCoinYield=>territories.where((t)=>t.ownerRealm==playerRealm || t.isImperialHolding).fold<int>(0,(sum,t)=>sum+t.dailyCoinYield);
  int get publicSupport=>territories.isEmpty?0:territories.map((t)=>t.publicSupport).reduce((a,b)=>a+b)~/territories.length;
  int get maxTitles=>3;
  int get titleConcentrationPenalty=>heldTitles>2?(heldTitles-2)*12:0;
  bool get canGrantTitle=>heldTitles<maxTitles;
  bool changePlayerReligion(String religion){if(!religions.any((r)=>r.name==religion))return false;playerReligion=religion;return true;}
  bool petitionForImperialTitle(){if(playerRole.toLowerCase().contains('emperor')||imperialPetitionFiled)return false;imperialPetitionFiled=true;return true;}
  bool requestGoldFromRuler(){if(goldRequestFiled||playerRole.toLowerCase().contains('emperor'))return false;goldRequestFiled=true;return publicSupport>=40;}

  PoliticalClaim? fileClaim({required String id,required String target,required String opponentRealm,required ClaimScope scope,required String basis,required int day}) {
    if (claims.any((c)=>c.claimant==playerRealm && c.expiresDay>day && !c.campaignStarted && (!c.resolved || c.accepted))) return null;
    final claim=PoliticalClaim(id:id,claimant:playerRealm,target:target,opponentRealm:opponentRealm,scope:scope,basis:basis,filedDay:day,expiresDay:day+1460);
    claims.add(claim);
    return claim;
  }

  bool holdClaimMeeting(String claimId,int day) {
    final claim=claims.where((c)=>c.id==claimId).firstOrNull;
    if(claim==null || day>claim.expiresDay || claim.meetingHeld) return false;
    claim.meetingHeld=true;
    return true;
  }

  bool resolveClaim(String claimId,{required bool accepted,required int day}) {
    final claim=claims.where((c)=>c.id==claimId).firstOrNull;
    if(claim==null || !claim.meetingHeld || claim.resolved || day>claim.expiresDay) return false;
    claim.accepted=accepted;
    claim.resolved=true;
    return true;
  }

  void expireTimedRecords(int day) {
    truces.removeWhere((t)=>day>=t.endsOnDay);
    claims.removeWhere((c)=>day>c.expiresDay);
  }

  int truceEndDay(String otherRealm) {
    final active=truces.where((t)=>t.appliesTo(playerRealm,otherRealm)).toList();
    if(active.isEmpty) return 0;
    return active.map((t)=>t.endsOnDay).reduce((a,b)=>a>b?a:b);
  }

  bool canLaunchClaimedCampaign(String claimId,{required int day}) {
    final claim=claims.where((c)=>c.id==claimId).firstOrNull;
    if(claim==null || !claim.accepted || !claim.resolved || claim.campaignStarted || !claim.meetingHeld || day>claim.expiresDay) return false;
    if(day<truceEndDay(claim.opponentRealm)) return false;
    claim.campaignStarted=true;
    return true;
  }

  void recordCampaignPeace(String otherRealm,int day) {
    truces.removeWhere((t)=>t.appliesTo(playerRealm,otherRealm));
    truces.add(CampaignTruce(firstRealm:playerRealm,secondRealm:otherRealm,endsOnDay:day+1095));
  }

  bool grantRulership(RulingTerritory territory,String newRuler) {
    if(!canGrantTitle) return false;
    territory.ruler=newRuler;
    territory.isImperialHolding=false;
    heldTitles++;
    if(heldTitles>=3) {
      for(final relation in relations.values) {
        relation.trust=(relation.trust-8).clamp(0,100);
        relation.respect=(relation.respect-5).clamp(0,100);
      }
    }
    return true;
  }

  int armyGroupCountFor(String ruler) => subordinateRulerCounts[ruler] ?? territories.where((t)=>t.ruler==ruler).fold(0,(sum,t)=>sum+t.barracks.clamp(1,4));
  bool startSkillTraining({required String skill,required int day,required int years}){if(years<2||years>4||training.any((t)=>t.name==skill))return false;training.add(ArmyTraining(name:skill,startedDay:day,durationDays:years*365));return true;}
  bool recruitGeneral(String name,int treasury) {
    if(treasury<180 || generals.any((g)=>g.name==name)) return false;
    generals.add(GeneralRecord(name:name,skill:35));
    return true;
  }
  bool trainElite({required String unitName,required int day,required int years,required bool emperor}) {
    if(years<2 || years>4 || training.any((t)=>t.name==unitName)) return false;
    if(!emperor && !unitName.toLowerCase().contains('city guard')) return false;
    training.add(ArmyTraining(name:unitName,startedDay:day,durationDays:years*365));
    return true;
  }
  bool completeTraining(int day) {
    var changed=false;
    for(final item in training) {
      if(!item.completed && day-item.startedDay>=item.durationDays) { item.completed=true; changed=true; }
    }
    return changed;
  }
  bool hireHero(String name) {
    final hero=heroes.where((h)=>h.name==name).firstOrNull;
    if(hero==null || hero.hired) return false;
    hero.hired=true;
    return true;
  }
  bool hireSpy(String name,String cover,int skill) {
    if(spies.any((s)=>s.name==name)) return false;
    spies.add(SpyAgent(name:name,cover:cover,skill:skill));
    return true;
  }
  void joinGuild(GuildKind guild) => guildMembership[guild]=true;
  void updateCityFaith(String territoryId,String religion) {
    final territory=territories.where((t)=>t.id==territoryId).firstOrNull;
    if(territory==null) return;
    final previous=religions.where((r)=>r.name==territory.religion).firstOrNull;
    if(previous!=null)previous.followers=(previous.followers-territory.population).clamp(0,1000000000).toInt();
    territory.religion=religion;
    final profile=religions.where((r)=>r.name==religion).firstOrNull;
    if(profile!=null){profile.followers+=territory.population;territory.publicSupport=(territory.publicSupport-(100-profile.tolerance)~/12).clamp(0,100).toInt();}
  }
  List<CityLeaderboardEntry> leadersBy(String metric) {
    final entries=territories.map((t)=>CityLeaderboardEntry(city:t.city,realm:t.ownerRealm??'Independent',trade:t.trade,governance:t.governance,military:t.military,strategy:t.strategy)).toList();
    entries.sort((a,b)=>switch(metric) {'trade'=>b.trade.compareTo(a.trade),'government'=>b.governance.compareTo(a.governance),'war'=>b.military.compareTo(a.military),_=>b.overall.compareTo(a.overall)});
    return entries;
  }
}

extension FirstOrNullEmpire<T> on Iterable<T> {
  T? get firstOrNull { final iterator=this.iterator; return iterator.moveNext()?iterator.current:null; }
}

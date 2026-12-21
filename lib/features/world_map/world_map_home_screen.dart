import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../game/phase_five_simulation.dart';
import '../../game/campaign_save_store.dart';
import '../../game/empire_systems.dart';
import '../../game/data/historical_world_data.dart';
import '../../game/data/world_name_registry.dart';
import '../../widgets/character_portrait.dart';

class WorldMapHomeScreen extends StatefulWidget {
 const WorldMapHomeScreen({super.key,this.playerName='New Ruler',this.startingPolity='Oyo polity',this.playerRole='Ruler',this.startingRulerTitle='Ruler',this.playerBackground='Administrative household',this.playerAmbition='Earn trust through service',this.enableStewardshipCampaign=false,this.restoredCampaign,this.onStartCharacter});
 final String playerName,startingPolity,playerRole,startingRulerTitle,playerBackground,playerAmbition;
 final bool enableStewardshipCampaign;
 final Map<String,dynamic>? restoredCampaign;
 final void Function(BuildContext context,String polity,String rulerTitle)? onStartCharacter;
 @override State<WorldMapHomeScreen> createState()=>_WorldMapHomeScreenState();
}

class _WorldMapHomeScreenState extends State<WorldMapHomeScreen> with WidgetsBindingObserver {
 final MapController map=MapController();
 late final PhaseFiveState sim=widget.restoredCampaign!=null?PhaseFiveState.fromSaveData(widget.restoredCampaign!):PhaseFiveState(playerName:widget.playerName,startingPolity:widget.startingPolity,playerRole:isEmperor?'Emperor':widget.playerRole,playerBackground:widget.playerBackground,playerAmbition:widget.playerAmbition,enableStewardshipCampaign:widget.enableStewardshipCampaign);
 HistoricalState? selected;
 Timer? clock;
 int tab=2;
 bool hasSavedCampaign=false;
 Map<String,dynamic>? savedCampaign;
 int _lastAutosavedDay=0;
 @override void initState(){super.initState();WidgetsBinding.instance.addObserver(this);_loadSavedCampaign();clock=Timer.periodic(const Duration(seconds:1),(_){if(mounted&&sim.speed>0&&sim.campaignOutcome==CampaignOutcome.active){setState((){for(var i=0;i<sim.speed;i++){sim.advanceDay();}});if(sim.day-_lastAutosavedDay>=5){_lastAutosavedDay=sim.day;_autosave();}}});}
 Future<void> _loadSavedCampaign() async {final data=await CampaignSaveStore.loadAutosave();if(!mounted)return;setState((){savedCampaign=data;hasSavedCampaign=data!=null;});}
 Future<void> _autosave() async {if(!widget.enableStewardshipCampaign)return;try{await CampaignSaveStore.autosave(sim.toSaveData());}catch(_){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Autosave could not be completed. Use Save Game to try again.')));}}
 Future<void> _saveToSlot(int slot) async {try{await CampaignSaveStore.save(sim.toSaveData(),slot:slot);if(mounted)ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Campaign saved to slot $slot.')));}catch(_){if(mounted)ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('Save failed. Check available device storage and try again.')));}}
 void _openSaveSlots(){showModalBottomSheet<void>(context:context,backgroundColor:panel,builder:(sheet)=>SafeArea(child:Padding(padding:const EdgeInsets.all(18),child:Column(mainAxisSize:MainAxisSize.min,crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('SAVE CAMPAIGN',style:TextStyle(color:gold,fontWeight:FontWeight.w900,letterSpacing:1.2)),const SizedBox(height:8),for(var slot=1;slot<=3;slot++)ListTile(leading:const Icon(Icons.save,color:gold),title:Text('Save slot $slot'),subtitle:const Text('Save current campaign progress'),onTap:(){Navigator.pop(sheet);_saveToSlot(slot);})]))));}
 Future<void> _loadFromSlot(int slot) async {final data=await CampaignSaveStore.load(slot:slot);if(!mounted)return;if(data==null){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('Save slot $slot is empty or unreadable.')));return;}Navigator.of(context).push(MaterialPageRoute(builder:(_)=>WorldMapHomeScreen(playerName:data['playerName']?.toString()??'New Ruler',startingPolity:data['startingPolity']?.toString()??'Oyo polity',playerRole:data['playerRole']?.toString()??'Ruler',playerBackground:data['playerBackground']?.toString()??'Administrative household',playerAmbition:data['playerAmbition']?.toString()??'Earn trust through service',enableStewardshipCampaign:true,restoredCampaign:data)));}
 void _openLoadSlots() async {final slots=await CampaignSaveStore.listSlots();if(!mounted)return;showModalBottomSheet<void>(context:context,backgroundColor:panel,builder:(sheet)=>SafeArea(child:Padding(padding:const EdgeInsets.all(18),child:Column(mainAxisSize:MainAxisSize.min,crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('LOAD CAMPAIGN',style:TextStyle(color:gold,fontWeight:FontWeight.w900,letterSpacing:1.2)),const SizedBox(height:8),for(var i=0;i<slots.length;i++)ListTile(leading:Icon(slots[i]==null?Icons.save_outlined:Icons.folder_open,color:gold),title:Text('Save slot ${i+1}'),subtitle:Text(slots[i]==null?'Empty slot': 'Day ${slots[i]!['day']??1} · ${slots[i]!['playerName']??'Unknown ruler'}'),enabled:slots[i]!=null,onTap:slots[i]==null?null:(){Navigator.pop(sheet);_loadFromSlot(i+1);})]))));}

 void _continueSavedCampaign(){final data=savedCampaign;if(data==null)return;Navigator.of(context).push(MaterialPageRoute(builder:(_)=>WorldMapHomeScreen(playerName:data['playerName']?.toString()??'New Ruler',startingPolity:data['startingPolity']?.toString()??'Oyo polity',playerRole:data['playerRole']?.toString()??'Ruler',playerBackground:data['playerBackground']?.toString()??'Administrative household',playerAmbition:data['playerAmbition']?.toString()??'Earn trust through service',enableStewardshipCampaign:true,restoredCampaign:data)));}
 @override void didChangeAppLifecycleState(AppLifecycleState state){if(state==AppLifecycleState.inactive||state==AppLifecycleState.paused||state==AppLifecycleState.detached){_autosave();}}
 @override void dispose(){WidgetsBinding.instance.removeObserver(this);clock?.cancel();map.dispose();super.dispose();}
 static const gold=Color(0xFFD8B56D),panel=Color(0xFF18231F),muted=Color(0xFF9BA79F);
 bool get isEmperor=>widget.playerRole.toLowerCase().contains('emperor')||widget.startingRulerTitle.toLowerCase().contains('emperor')||widget.startingPolity.toLowerCase().contains('empire');

 @override Widget build(BuildContext context)=>Scaffold(
  backgroundColor:const Color(0xFF0D1512),
  appBar:AppBar(
   title:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Text('THE LIVING WORLD',style:TextStyle(fontSize:13,fontWeight:FontWeight.w800,letterSpacing:1.6)),
    Text('${widget.playerName.toUpperCase()} · ${widget.startingPolity.toUpperCase()}',style:const TextStyle(fontSize:9,color:gold,letterSpacing:1.1))
   ]),
   actions:[
    if(widget.enableStewardshipCampaign)...[IconButton(onPressed:_openSaveSlots,tooltip:'Save campaign',icon:const Icon(Icons.save_outlined)),IconButton(onPressed:_openLoadSlots,tooltip:'Load campaign',icon:const Icon(Icons.folder_open))],
    PopupMenuButton<int>(tooltip:'Simulation speed',onSelected:(v){setState(()=>sim.speed=v);_autosave();},itemBuilder:(_)=>[
     const PopupMenuItem(value:0,child:Text('Pause simulation')),
     const PopupMenuItem(value:1,child:Text('1× · 1 day / second')),
     const PopupMenuItem(value:3,child:Text('3× · 3 days / second')),
     const PopupMenuItem(value:5,child:Text('5× · 5 days / second')),
    ],child:Padding(padding:const EdgeInsets.symmetric(horizontal:14),child:Center(child:Text(sim.speed==0?'PAUSED':'${sim.speed}×',style:const TextStyle(color:gold,fontWeight:FontWeight.bold))))),
    IconButton(onPressed:sim.campaignOutcome!=CampaignOutcome.active?null:(){setState(()=>sim.advanceDays(30));_autosave();},icon:const Icon(Icons.fast_forward),tooltip:'Advance 30 days')
   ]),
  body:SafeArea(child:IndexedStack(index:tab,children:[_dashboard(),_news(),_mapPage(),_army(),_plots()])),
  bottomNavigationBar:NavigationBar(
   backgroundColor:panel,selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),
   labelBehavior:NavigationDestinationLabelBehavior.onlyShowSelected,
   destinations:const[
    NavigationDestination(icon:Icon(Icons.account_balance),label:'Kingdom'),
    NavigationDestination(icon:Icon(Icons.auto_stories),label:'Chronicles'),
    NavigationDestination(icon:Icon(Icons.public),label:'Map'),
    NavigationDestination(icon:Icon(Icons.shield),label:'Army'),
    NavigationDestination(icon:Icon(Icons.visibility),label:'Plots'),
   ]),
 );

 Widget _mapPage()=>Column(children:[
  Padding(padding:const EdgeInsets.fromLTRB(14,10,14,8),child:Row(children:[
   Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Text('EXPLORE THE WORLD',style:TextStyle(color:gold,fontSize:10,letterSpacing:1.5,fontWeight:FontWeight.bold)),
    Text('Year ${sim.year} · Day ${sim.dayOfYear}',style:const TextStyle(fontSize:20,fontWeight:FontWeight.w800))
   ])),
   TextButton.icon(onPressed:(){map.move(const LatLng(18,8),1.5);},icon:const Icon(Icons.center_focus_strong),label:const Text('Reset'))
  ])),
  Expanded(child:ClipRRect(borderRadius:BorderRadius.circular(16),child:FlutterMap(
   mapController:map,
   options:const MapOptions(initialCenter:LatLng(18,8),initialZoom:1.5,minZoom:1,maxZoom:10),
   children:[
    TileLayer(urlTemplate:'https://tile.openstreetmap.org/{z}/{x}/{y}.png',userAgentPackageName:'com.example.african_empires'),
    MarkerLayer(markers:historicalStates1500.map((s)=>Marker(point:LatLng(s.lat,s.lon),width:136,height:56,child:GestureDetector(
     onTap:(){setState(()=>selected=s);},
     child:Column(mainAxisSize:MainAxisSize.min,children:[
      Container(padding:const EdgeInsets.symmetric(horizontal:7,vertical:4),decoration:BoxDecoration(color:const Color(0xEE17221D),borderRadius:BorderRadius.circular(7),border:Border.all(color:selected?.id==s.id?gold:Colors.white30)),child:Text(s.name,textAlign:TextAlign.center,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:9,fontWeight:FontWeight.bold))),
      const Icon(Icons.location_on,color:gold,size:18)
     ])
    ))).toList()),
    if(sim.wars.isNotEmpty)MarkerLayer(markers:sim.wars.map((war)=>Marker(point:LatLng(war.lat,war.lon),width:152,height:72,child:GestureDetector(onTap:()=>setState(()=>tab=3),child:Column(mainAxisSize:MainAxisSize.min,children:[
     Container(padding:const EdgeInsets.all(5),decoration:BoxDecoration(color:Colors.red.shade900,borderRadius:BorderRadius.circular(7)),child:const Icon(Icons.location_city,color:Colors.white,size:17)),
     Text(war.city,style:const TextStyle(color:Colors.redAccent,fontSize:9,fontWeight:FontWeight.bold)),
     Text('${war.attacker} vs ${war.defender}',maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(color:Colors.white,fontSize:7))
    ])))).toList())
   ],
  ))),
  if(selected!=null)Container(width:double.infinity,margin:const EdgeInsets.fromLTRB(12,8,12,10),padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(14),border:Border.all(color:gold.withValues(alpha:.5))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Row(children:[Expanded(child:Text(selected!.name,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:17))),IconButton(onPressed:()=>setState(()=>selected=null),icon:const Icon(Icons.close))]),
   Text('${selected!.region} · Capital/centre: ${selected!.capital}',style:const TextStyle(color:muted,fontSize:11)),
   const SizedBox(height:5),Text('${selected!.rulerTitle} · ${selected!.yearNote}',style:const TextStyle(color:muted,fontSize:10)),
   if(selected!.id=='oyo')TextButton.icon(onPressed:()=>_showHistoricalPerson(historicalPeople1500.firstWhere((person)=>person.id=='oyo-onigbogi')),icon:const Icon(Icons.history_edu),label:const Text('View Alaafin Onigbogi historical profile')),
   if(selected!.id=='benin')TextButton.icon(onPressed:()=>_showHistoricalPerson(historicalPeople1500.firstWhere((person)=>person.id=='benin-ozolua')),icon:const Icon(Icons.history_edu),label:const Text('View Oba Ozolua historical profile')),
   if(selected!.id=='ile-ife')...[
    const SizedBox(height:10),
    Container(width:double.infinity,padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:const Color(0xFF101A16),borderRadius:BorderRadius.circular(10)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     const Text('HISTORICAL RESEARCH · 1500 AD',style:TextStyle(color:gold,fontSize:9,fontWeight:FontWeight.w800,letterSpacing:1.1)),
     const SizedBox(height:5),
     Text(ileIfePolity1500.statusNote,style:const TextStyle(color:muted,fontSize:10)),
     const SizedBox(height:5),
     Text('Evidence confidence: ${ileIfePolity1500.confidence.name}',style:const TextStyle(color:gold,fontSize:9)),
     const SizedBox(height:5),
     Text(ileIfePolity1500.boundaryNote!,style:const TextStyle(color:muted,fontSize:10)),
    ]))
   ],
   if(selected!.id=='benin')...[
    const SizedBox(height:10),
    Container(width:double.infinity,padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:const Color(0xFF101A16),borderRadius:BorderRadius.circular(10)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     const Text('HISTORICAL RESEARCH · 1500 AD',style:TextStyle(color:gold,fontSize:9,fontWeight:FontWeight.w800,letterSpacing:1.1)),
     const SizedBox(height:5),
     Text(beninPolity1500.statusNote,style:const TextStyle(color:muted,fontSize:10)),
     const SizedBox(height:5),
     Text('Ruler: ${beninPolity1500.rulerTitle} ${beninPolity1500.rulerName} · evidence: ${beninPolity1500.confidence.name}',style:const TextStyle(color:gold,fontSize:9)),
     const SizedBox(height:5),
     Text(beninPolity1500.boundaryNote!,style:const TextStyle(color:muted,fontSize:10)),
    ]))
   ],
   if(selected!.id=='oyo')...[
    const SizedBox(height:10),
    Container(width:double.infinity,padding:const EdgeInsets.all(10),decoration:BoxDecoration(color:const Color(0xFF101A16),borderRadius:BorderRadius.circular(10)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     const Text('HISTORICAL RESEARCH · 1500 AD',style:TextStyle(color:gold,fontSize:9,fontWeight:FontWeight.w800,letterSpacing:1.1)),
     const SizedBox(height:5),
     Text(oyoPolity1500.statusNote,style:const TextStyle(color:muted,fontSize:10)),
     const SizedBox(height:5),
     Text(oyoPolity1500.boundaryNote!,style:const TextStyle(color:muted,fontSize:10)),
     const SizedBox(height:5),
     Text('${oyoPolity1500.sourceIds.length} research sources linked · evidence confidence: ${oyoPolity1500.confidence.name}',style:const TextStyle(color:gold,fontSize:9))
    ]))
   ],
   const SizedBox(height:9),
    if(selected!.id=='oyo'||selected!.id=='benin')
     SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:widget.onStartCharacter==null?null:()=>widget.onStartCharacter!(context,selected!.name,selected!.rulerTitle),icon:const Icon(Icons.flag),label:Text(selected!.id=='benin'?'START BENIN 1500 COURT CAMPAIGN':'START OYO 1500 STEWARDSHIP CAMPAIGN')))
    else
     const SizedBox(width:double.infinity,child:OutlinedButton(onPressed:null,child:Text('ATLAS ONLY · CAMPAIGN IN DEVELOPMENT')))
  ]))
 ]);

 Widget _dashboard()=>_list('YOUR KINGDOM','Your people, court, economy and institutions',[
  _hero(widget.enableStewardshipCampaign?(sim.isBeninCampaign?'BENIN 1500 · ROYAL COURT CAMPAIGN':'OYO 1500 · STEWARDSHIP CAMPAIGN'):'HISTORICAL WORLD ATLAS',widget.enableStewardshipCampaign?'${sim.playerName} · ${sim.isBeninCampaign?'Oba':'Ruler'} of ${sim.startingPolity}':'Choose Oyo on the map to begin the first playable campaign'),
   if(widget.enableStewardshipCampaign)_campaignPanel(),
   if(!widget.enableStewardshipCampaign)...[ _card('No active campaign','Explore the world atlas, then select Oyo to start the first playable scenario.',Icons.flag), if(hasSavedCampaign)_card('Continue saved campaign','Resume ${savedCampaign?['playerName']??'your ruler'} · ${savedCampaign?['startingPolity']??'Oyo'} · day ${savedCampaign?['day']??1}',Icons.play_arrow,onTap:_continueSavedCampaign), ],
   Wrap(spacing:8,runSpacing:8,children:[
   _stat('Treasury','${sim.treasury}',Icons.account_balance),
   _stat('Food reserves','${sim.food}',Icons.grass),
   _stat('Monthly coin','${sim.empire.totalCoinYield*30}',Icons.monetization_on),
   _stat('Public support','${sim.empire.publicSupport}%',Icons.favorite),
   _stat('Stability','${sim.stability}/100',Icons.balance),
  ]),
  _section('GOVERNMENT & PALACE'),
  _kingdomGrid([
   _kingdomChip('The Palace','Court and royal household',Icons.castle,onTap:()=>_openKingdomModule('Palace')),
   _kingdomChip('People & characters','${sim.people.length} named people',Icons.groups,onTap:()=>_openKingdomModule('People')),
   _kingdomChip('Territories & titles','${sim.empire.territories.length} governed territories',Icons.map,onTap:()=>_openKingdomModule('Territories')),
   _kingdomChip('Law & justice',sim.lawReviewDue?'Four-year review due':'Review and institutions',Icons.gavel,onTap:sim.lawReviewDue?(){setState(sim.reviewLaws);}:()=>_openKingdomModule('Law & Justice')),
  ]),
  _section('ECONOMY & DEVELOPMENT'),
  _kingdomGrid([
   _kingdomChip('Trade caravan','Markets and agreements',Icons.swap_horiz,onTap:()=>_openKingdomModule('Trade Caravan')),
   _kingdomChip('Foreign courts','Relations, treaties and diplomacy',Icons.handshake,onTap:()=>_openKingdomModule('Diplomacy')),
   _kingdomChip('City rankings','Compare city development',Icons.leaderboard,onTap:()=>_openKingdomModule('City Rankings')),
   _kingdomChip('The Forge','Technology and craftsmanship',Icons.hardware,onTap:()=>_openKingdomModule('Forge')),
   _kingdomChip('Religion & beliefs','Faith and local traditions',Icons.temple_buddhist,onTap:()=>_openKingdomModule('Religion')),
  ]),
  _section('PEOPLE, GUILDS & THE WORLD'),
  _kingdomGrid([
   _kingdomChip('Heroes','Discover and hire specialists',Icons.military_tech,onTap:()=>_openKingdomModule('Heroes')),
   _kingdomChip('Historical people','Sourced rulers and dynasties',Icons.history_edu,onTap:_openHistoricalDirectory),
   _kingdomChip('Orders','Societies and membership',Icons.shield_moon,onTap:()=>_openKingdomModule('Orders')),
   _kingdomChip('The Ancient Ones','An influential old order',Icons.auto_awesome,onTap:()=>_openKingdomModule('Ancient Ones')),
   _kingdomChip('Guild Hall','Guilds and their services',Icons.account_balance,onTap:()=>_openKingdomModule('Guild Hall')),
   _kingdomChip('Expeditions','Journeys beyond your borders',Icons.explore,onTap:()=>_openKingdomModule('Expeditions')),
   _kingdomChip('Tournaments','Recognition and invitations',Icons.emoji_events,onTap:()=>_openKingdomModule('Tournaments')),
   _kingdomChip('Promenade','Public places and relationships',Icons.directions_walk,onTap:()=>_openKingdomModule('Promenade')),
   _kingdomChip('The Witch','Lore, rumours and old knowledge',Icons.auto_awesome,onTap:()=>_openKingdomModule('The Witch')),
   _kingdomChip('Claims & council','Claims and formal meetings',Icons.gavel,onTap:()=>_openKingdomModule('Claims & Council')),
  ]),
 ]);

 void _runCampaignAction(bool Function() action,String message){
  var success=false;setState(()=>success=action());
  if(success)_autosave();
  if(!success&&mounted){ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text(message)));}
 }
 Widget _campaignPanel()=>Card(color:panel,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(16),side:BorderSide(color:gold.withValues(alpha:.28))),child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Row(children:[const Expanded(child:Text('YOUR CAMPAIGN',style:TextStyle(color:gold,fontWeight:FontWeight.w900,letterSpacing:1.2,fontSize:11))),Text(sim.campaignOutcome==CampaignOutcome.active?(sim.isBeninCampaign?'1500–1504':'1500–1503'):sim.campaignOutcome==CampaignOutcome.victory?'VICTORY':'DEFEAT',style:TextStyle(color:sim.campaignOutcome==CampaignOutcome.defeat?Colors.redAccent:gold,fontWeight:FontWeight.w800,fontSize:9))]),
  const SizedBox(height:6),Text(sim.campaignOutcome==CampaignOutcome.active?(sim.isBeninCampaign?'The Benin royal court campaign':'The Oyo stewardship challenge'):'Campaign ${sim.campaignOutcome.name.toUpperCase()}',style:const TextStyle(fontSize:16,fontWeight:FontWeight.w800)),
  const SizedBox(height:4),Text(sim.campaignOutcomeReason??'${sim.isBeninCampaign?'Balance palace authority, guild production, city markets and external exchange before the four-year court deadline.':'Make decisions, manage resources and settle the provincial crisis before the three-year deadline.'}',style:const TextStyle(color:muted,fontSize:11,height:1.4)),
  const SizedBox(height:10),Row(children:[Expanded(child:Text('${sim.completedObjectives}/${sim.campaignObjectives.length} objectives complete',style:const TextStyle(fontSize:10,fontWeight:FontWeight.w700))),Text('${sim.daysRemaining} days left',style:const TextStyle(color:muted,fontSize:10))]),
  const SizedBox(height:6),ClipRRect(borderRadius:BorderRadius.circular(8),child:LinearProgressIndicator(value:sim.completedObjectives/sim.campaignObjectives.length,minHeight:7,backgroundColor:Colors.white10,color:gold)),
  const SizedBox(height:8),
  ...sim.campaignObjectives.map((o)=>Padding(padding:const EdgeInsets.symmetric(vertical:3),child:Row(children:[
   Icon(o.completed?Icons.check_circle:Icons.radio_button_unchecked,color:o.completed?gold:muted,size:15),const SizedBox(width:8),
   Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(o.title,style:TextStyle(fontSize:11,fontWeight:FontWeight.w700,color:o.completed?gold:Colors.white)),Text(o.description,style:const TextStyle(fontSize:9,color:muted))])),
   Text(o.id=='projects'?' ${o.progress}/${o.target}':o.id=='support'?' ${o.progress}%':o.id=='stability'?' ${o.progress}/${o.target}':o.id=='treasury'?' ${o.progress} coin':'${o.completed?'DONE':'PENDING'}',style:const TextStyle(fontSize:9,color:muted)),
  ]))),
  if(sim.campaignOutcome==CampaignOutcome.active)...[
   if(sim.isBeninCampaign)...[
    const Divider(color:Colors.white12,height:18),const Text('BENIN COURT & CITY ECONOMY · 30 DAYS PER DECISION',style:TextStyle(color:gold,fontWeight:FontWeight.w800,fontSize:9,letterSpacing:1)),
    const SizedBox(height:8),Wrap(spacing:7,runSpacing:7,children:[
     _campaignAction('Court audience','20 coin · 15 days',sim.treasury<20||sim.day-sim.beninLastAudienceDay<90,sim.holdBeninCourtAudience,'A court audience costs 20 coin and can be held once every 90 days.'),
     _campaignAction('Guild compact','70 coin',sim.beninGuildCompactEstablished||sim.treasury<70,sim.establishBeninGuildCompact,'The guild compact needs 70 coin or has already been established.'),
     _campaignAction('Royal craft commission','45 coin',!sim.beninGuildCompactEstablished||sim.beninCraftCommissionsCompleted>=2||sim.treasury<45,sim.commissionBeninCraftwork,'Establish the guild compact first; each commission costs 45 coin.'),
     _campaignAction('Market charter','65 coin',sim.beninTradeCharterEstablished||sim.treasury<65,sim.establishBeninTradeCharter,'The market charter needs 65 coin or has already been issued.'),
     _campaignAction('Portuguese trade treaty','30 coin',sim.beninTradeTreatySecured||sim.treasury<30||sim.activeTradeAgreements>=2,sim.secureBeninTradeTreaty,'The Portuguese court treaty needs 30 coin, an available treaty slot and sufficient relations.'),
    ]),
    if(sim.beninCourtQuestionPending)...[
     const SizedBox(height:12),Container(width:double.infinity,padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFF30291D),borderRadius:BorderRadius.circular(12),border:Border.all(color:gold.withValues(alpha:.45))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      const Text('ROYAL COURT HEARING',style:TextStyle(color:gold,fontWeight:FontWeight.w900,fontSize:10,letterSpacing:1)),const SizedBox(height:5),
      const Text('The court asks how guild and market voices should participate in palace decisions. This is a fictional campaign dilemma built around documented guild traditions, not a claim that this exact reform occurred in 1500.',style:TextStyle(color:Colors.white70,fontSize:10,height:1.4)),
      const SizedBox(height:8),Wrap(spacing:8,children:[
       FilledButton(onPressed:sim.treasury<25?null:()=>_runCampaignAction(()=>sim.resolveBeninCourtQuestion(recogniseGuildVoice:true),'You need 25 coin to convene the wider court compact.'),child:const Text('Recognise consultative voice · 25')),
       OutlinedButton(onPressed:()=>_runCampaignAction(()=>sim.resolveBeninCourtQuestion(recogniseGuildVoice:false),'The court hearing is no longer active.'),child:const Text('Retain palace-led process')),
      ]),
     ])),
    ],
   ],
   if(!sim.isBeninCampaign)...[
   const Divider(color:Colors.white12,height:18),const Text('STRATEGIC ACTIONS · 30 DAYS EACH (CRISES: 15 DAYS)',style:TextStyle(color:gold,fontWeight:FontWeight.w800,fontSize:9,letterSpacing:1)),
   const SizedBox(height:8),Wrap(spacing:7,runSpacing:7,children:[
    _campaignAction('Build granary','65 coin',sim.granaryBuilt||sim.treasury<65,sim.buildGranary,'Granary unavailable: check funds or existing project.'),
    _campaignAction('Market charter','85 coin',sim.marketCharterEstablished||sim.treasury<85,sim.establishMarketCharter,'Market charter unavailable: check funds or existing project.'),
    _campaignAction('Improve roads','110 coin',sim.roadNetworkBuilt||sim.treasury<110,sim.improveRoadNetwork,'Road project unavailable: check funds or existing project.'),
    _campaignAction('Hold council','35 coin',sim.treasury<35,sim.holdCouncilAssembly,'You need 35 coin for a council assembly.'),
    _campaignAction('Trade accord','50 coin',sim.activeTradeAgreements>=2||sim.treasury<50,sim.negotiateTradeAccord,'Trade accord unavailable: check funds or agreement limit.'),
    _campaignAction('Import food','30 coin',sim.treasury<30,sim.importFood,'You need 30 coin to import food.'),
    _campaignAction('Public festival','45 coin',sim.publicFestivalHeld||sim.treasury<45,sim.holdPublicFestival,'Festival unavailable: check funds or previous festival.'),
   ]),
   if(sim.provinceCrisisPending)...[
    const SizedBox(height:12),Container(width:double.infinity,padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFF30291D),borderRadius:BorderRadius.circular(12),border:Border.all(color:gold.withValues(alpha:.45))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     const Text('PROVINCIAL AUTHORITY CRISIS',style:TextStyle(color:gold,fontWeight:FontWeight.w900,fontSize:10,letterSpacing:1)),const SizedBox(height:5),
     const Text('The provincial leadership wants clearer local authority. Recognising the request costs 40 coin but improves support and stability. Rejecting it preserves central control but creates resentment.',style:TextStyle(color:Colors.white70,fontSize:10,height:1.4)),
     const SizedBox(height:8),Wrap(spacing:8,children:[
      FilledButton(onPressed:sim.treasury<40?null:()=>_runCampaignAction(()=>sim.resolveProvinceCrisis(recogniseLocalAuthority:true),'You need 40 coin to negotiate recognition.'),child:const Text('Recognise · 40')),
      OutlinedButton(onPressed:()=>_runCampaignAction(()=>sim.resolveProvinceCrisis(recogniseLocalAuthority:false),'The crisis is no longer active.'),child:const Text('Reject request')),
     ]),
    ])),
   ],
   ],
   ...sim.throneClaims.where((claim)=>!claim.resolved).map((claim)=>Container(margin:const EdgeInsets.only(top:10),padding:const EdgeInsets.all(12),decoration:BoxDecoration(color:const Color(0xFF30291D),borderRadius:BorderRadius.circular(12)),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text('THRONE CLAIM · ${claim.claimant}',style:const TextStyle(color:gold,fontWeight:FontWeight.w800,fontSize:10)),
    const Text('A powerful subordinate ruler has raised a claim. The court must decide whether to recognise the claimant or reject the challenge.',style:TextStyle(color:Colors.white70,fontSize:10)),
    Wrap(spacing:8,children:[
     TextButton(onPressed:(){setState(()=>sim.resolveThroneClaim(claim.claimant,recognise:true));_autosave();},child:const Text('Recognise claim')),
     TextButton(onPressed:(){setState(()=>sim.resolveThroneClaim(claim.claimant,recognise:false));_autosave();},child:const Text('Reject claim')),
    ]),
   ]))),
  ],
  if(sim.campaignOutcome!=CampaignOutcome.active)...[
   const SizedBox(height:12),FilledButton.icon(onPressed:()=>Navigator.of(context).pop(),icon:const Icon(Icons.public),label:const Text('RETURN TO WORLD ATLAS')),
  ],
 ])));
 Widget _campaignAction(String title,String cost,bool disabled,bool Function() action,String message)=>SizedBox(width:MediaQuery.sizeOf(context).width/2-42,child:OutlinedButton(onPressed:disabled||sim.campaignOutcome!=CampaignOutcome.active?null:()=>_runCampaignAction(action,message),style:OutlinedButton.styleFrom(padding:const EdgeInsets.symmetric(horizontal:8,vertical:10),side:BorderSide(color:gold.withValues(alpha:.3))),child:Column(mainAxisSize:MainAxisSize.min,children:[Text(title,textAlign:TextAlign.center,style:const TextStyle(fontSize:10,fontWeight:FontWeight.w800)),const SizedBox(height:2),Text(cost,style:const TextStyle(fontSize:9,color:muted))])));
 
 void _openKingdomModule(String module)=>showModalBottomSheet<void>(
  context:context,isScrollControlled:true,backgroundColor:panel,
  builder:(sheetContext)=>SafeArea(child:Padding(
   padding:const EdgeInsets.fromLTRB(18,18,18,24),
   child:SingleChildScrollView(child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
    Row(children:[Expanded(child:Text(module.toUpperCase(),style:const TextStyle(fontSize:17,fontWeight:FontWeight.w900,letterSpacing:1.1))),IconButton(onPressed:()=>Navigator.pop(sheetContext),icon:const Icon(Icons.close))]),
    const SizedBox(height:8),
    ..._moduleContents(module,sheetContext),
   ])),
  )),
 );


 void _openHistoricalDirectory() {
  var query='';
  showDialog<void>(
   context:context,
   builder:(dialogContext)=>StatefulBuilder(builder:(context,refresh){
    final normalized=query.trim().toLowerCase();
    final people=historicalPeople1500.where((person){
     final polity=person.polityId=='oyo-polity'?'Oyo':'Benin';
     return normalized.isEmpty || person.name.toLowerCase().contains(normalized) ||
       person.title.toLowerCase().contains(normalized) ||
       person.periodLabel.toLowerCase().contains(normalized) ||
       polity.toLowerCase().contains(normalized);
    }).toList();
    return Dialog(
     backgroundColor:panel,
     shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(18),side:BorderSide(color:gold.withValues(alpha:.3))),
     child:ConstrainedBox(
      constraints:const BoxConstraints(maxWidth:520,maxHeight:720),
      child:SingleChildScrollView(padding:const EdgeInsets.all(18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
       Row(children:[const Expanded(child:Text('HISTORICAL PEOPLE & DYNASTIES',style:TextStyle(fontWeight:FontWeight.w900,fontSize:15,letterSpacing:1))),IconButton(onPressed:()=>Navigator.pop(dialogContext),icon:const Icon(Icons.close))]),
       const Text('Source-backed historical profiles. These are separate from procedurally generated game characters.',style:TextStyle(color:muted,fontSize:11,height:1.4)),
       const SizedBox(height:12),
       TextField(
        onChanged:(value)=>refresh(()=>query=value),
        decoration:InputDecoration(
         hintText:'Search name, title or polity',
         prefixIcon:const Icon(Icons.search),
         filled:true,fillColor:const Color(0xFF101A16),
         border:OutlineInputBorder(borderRadius:BorderRadius.circular(12),borderSide:BorderSide.none),
        ),
       ),
       const SizedBox(height:10),
       _section('HISTORICAL INDIVIDUALS'),
       if(people.isEmpty)const Padding(padding:EdgeInsets.all(12),child:Text('No matching historical profiles.',style:TextStyle(color:muted))),
       ...people.map((person)=>Card(
        color:const Color(0xFF101A16),
        child:ListTile(
         leading:const CircleAvatar(backgroundColor:Color(0xFF304438),child:Icon(Icons.person,color:gold)),
         title:Text('${person.title} ${person.name}',style:const TextStyle(fontWeight:FontWeight.w800,fontSize:13)),
         subtitle:Text('${person.polityId=='oyo-polity'?'Oyo':'Benin'} · ${person.periodLabel}',style:const TextStyle(color:muted,fontSize:10)),
         trailing:const Icon(Icons.chevron_right,color:gold),
         onTap:(){Navigator.pop(dialogContext);_showHistoricalPerson(person);},
        ),
       )),
       _section('ROYAL HOUSES'),
       ...historicalDynasties1500.map((dynasty)=>Container(
        width:double.infinity,margin:const EdgeInsets.only(bottom:8),padding:const EdgeInsets.all(12),
        decoration:BoxDecoration(color:const Color(0xFF101A16),borderRadius:BorderRadius.circular(12),border:Border.all(color:Colors.white10)),
        child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
         Text(dynasty.name,style:const TextStyle(color:gold,fontWeight:FontWeight.w800,fontSize:12)),
         const SizedBox(height:4),
         Text(dynasty.summary,style:const TextStyle(color:Colors.white70,fontSize:10,height:1.4)),
         const SizedBox(height:5),
         Text('Evidence: ${dynasty.confidence.name} · ${dynasty.memberPersonIds.length} linked profile(s)',style:const TextStyle(color:muted,fontSize:9)),
         Text(dynasty.successionNote,style:const TextStyle(color:muted,fontSize:10,height:1.35)),
        ]),
       )),
       _section('DOCUMENTED SUCCESSION'),
       ...historicalSuccessions1500.map((succession){
        final predecessor=historicalPeople1500.firstWhere((p)=>p.id==succession.predecessorPersonId);
        final successor=historicalPeople1500.firstWhere((p)=>p.id==succession.successorPersonId);
        return Card(color:const Color(0xFF101A16),child:ListTile(
         leading:const Icon(Icons.account_tree,color:gold),
         title:Text('${predecessor.name} → ${successor.name}',style:const TextStyle(fontSize:12,fontWeight:FontWeight.w800)),
         subtitle:Text('${succession.relationship} · ${succession.dateLabel}\n${succession.note}',style:const TextStyle(color:muted,fontSize:10,height:1.4)),
        ));
       }),
       const SizedBox(height:8),
       const Text('Unknown or disputed genealogical links are intentionally left blank. Dates marked “c.” are approximate.',style:TextStyle(color:muted,fontSize:9,height:1.4)),
      ])),
     ),
    );
   }),
  );
 }

 void _showHistoricalPerson(HistoricalPersonRecord person) {
  final polity=person.polityId=='oyo-polity'?'Oyo polity':'Kingdom of Benin';
  showDialog<void>(
   context:context,
   builder:(dialogContext)=>Dialog(
    backgroundColor:panel,
    shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20),side:BorderSide(color:gold.withValues(alpha:.35))),
    child:ConstrainedBox(
     constraints:const BoxConstraints(maxWidth:460,maxHeight:680),
     child:SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
      Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
       const CircleAvatar(radius:30,backgroundColor:Color(0xFF304438),child:Icon(Icons.account_balance,color:gold,size:28)),
       const SizedBox(width:13),
       Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(person.name,style:const TextStyle(fontSize:20,fontWeight:FontWeight.w900)),
        Text(person.title,style:const TextStyle(color:gold,fontSize:12,fontWeight:FontWeight.w700)),
        Text(polity.toUpperCase(),style:const TextStyle(color:muted,fontSize:9,letterSpacing:1.1)),
       ])),
       IconButton(onPressed:()=>Navigator.pop(dialogContext),icon:const Icon(Icons.close)),
      ]),
      const SizedBox(height:14),
      _section('HISTORICAL PERIOD'),
      _profileLine('Period',person.periodLabel),
      _profileLine('Evidence',person.confidence.name.toUpperCase()),
      const SizedBox(height:12),
      _section('BIOGRAPHY'),
      Text(person.biography,style:const TextStyle(color:Colors.white70,fontSize:12,height:1.5)),
      if(person.relationshipNote!=null)...[
       const SizedBox(height:12),_section('FAMILY & SUCCESSION'),
       Text(person.relationshipNote!,style:const TextStyle(color:Colors.white70,fontSize:11,height:1.45)),
      ],
      if(person.uncertaintyNote!=null)...[
       const SizedBox(height:12),_section('HISTORICAL UNCERTAINTY'),
       Text(person.uncertaintyNote!,style:const TextStyle(color:muted,fontSize:10,height:1.45)),
      ],
      const SizedBox(height:12),_section('RESEARCH SOURCES'),
      ...person.sourceIds.map((sourceId){
       final source=historicalSources[sourceId]!;
       return Padding(padding:const EdgeInsets.only(bottom:8),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(source.title,style:const TextStyle(fontSize:10,fontWeight:FontWeight.w700)),
        Text('${source.author??source.sourceType} · ${source.publishedYear??'Publication year not listed'}',style:const TextStyle(color:muted,fontSize:9)),
        SelectableText(source.url,style:const TextStyle(color:gold,fontSize:9)),
       ]));
      }),
      const SizedBox(height:8),
      const Text('Historical profile · not a procedurally generated character.',style:TextStyle(color:muted,fontSize:9)),
     ])),
    ),
   ),
  );
 }

 void _showNamedProfile(String name,String role,PoliticalRank rank,{String biography='A named member of the wider political community.',List<String> traits=const ['Experienced','Well-connected']}) {
  final existing=sim.people.where((person)=>person.name==name).firstOrNull;
  _showPersonDetails(existing??WorldPerson(name:name,role:role,rank:rank,origin:sim.startingPolity,age:32,birthYear:sim.year-32,biography:biography,traits:traits));
 }

 void _showPersonDetails(WorldPerson person) {
  showDialog<void>(
   context:context,
   builder:(dialogContext)=>Dialog(
    backgroundColor:panel,
    shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(20),side:BorderSide(color:gold.withValues(alpha:.35))),
    child:ConstrainedBox(
     constraints:const BoxConstraints(maxWidth:440,maxHeight:680),
     child:SingleChildScrollView(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisSize:MainAxisSize.min,children:[
      Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
       CharacterPortrait(seed:person.name,size:82),
       const SizedBox(width:14),
       Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(person.name,style:const TextStyle(fontSize:19,fontWeight:FontWeight.w900)),
        const SizedBox(height:4),
        Text(person.role,style:const TextStyle(color:gold,fontSize:12,fontWeight:FontWeight.w700)),
        Text(person.rank.name.toUpperCase(),style:const TextStyle(color:muted,fontSize:9,letterSpacing:1.2)),
       ])),
       IconButton(onPressed:()=>Navigator.pop(dialogContext),icon:const Icon(Icons.close)),
      ]),
      const SizedBox(height:16),
      _section('PERSONAL RECORD'),
      _profileLine('Age','${person.age} years'),
      _profileLine('Born','${person.birthYear} AD (approx.)'),
      _profileLine('Culture',person.culture.replaceAll('_',' ').toUpperCase()),
      _profileLine('Homeland',person.origin),
      const SizedBox(height:12),
      _section('BIOGRAPHY'),
      Text(person.biography,style:const TextStyle(color:Colors.white70,height:1.5,fontSize:12)),
      const SizedBox(height:12),
      _section('PERSONAL TRAITS'),
      Wrap(spacing:6,runSpacing:6,children:person.traits.map((trait)=>Container(padding:const EdgeInsets.symmetric(horizontal:10,vertical:6),decoration:BoxDecoration(color:const Color(0xFF26372F),borderRadius:BorderRadius.circular(20),border:Border.all(color:gold.withValues(alpha:.2))),child:Text(trait,style:const TextStyle(color:gold,fontSize:10)))).toList()),
      const SizedBox(height:12),
      _section('COURT & CHARACTER'),
      _meter('Trust',person.stats.trust),_meter('Respect',person.stats.respect),_meter('Loyalty',person.stats.loyalty),_meter('Influence',person.stats.influence),_meter('Ambition',person.stats.ambition),_meter('Intelligence',person.stats.intelligence),_meter('Intrigue',person.stats.intrigue),_meter('Detection',person.stats.detection),_meter('Legitimacy',person.stats.legitimacy),
      const SizedBox(height:8),
      const Text('Procedural character profile. Historical figures will use separately researched biographies and source citations.',style:TextStyle(color:muted,fontSize:9,height:1.4)),
     ])),
    ),
   ),
  );
 }

 Widget _profileLine(String label,String value)=>Padding(padding:const EdgeInsets.only(top:5),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
  SizedBox(width:82,child:Text(label,style:const TextStyle(color:muted,fontSize:11))),
  Expanded(child:Text(value,style:const TextStyle(fontSize:11,fontWeight:FontWeight.w600))),
 ]));

 List<Widget> _moduleContents(String module,BuildContext sheetContext){
  void close()=>Navigator.pop(sheetContext);
  Widget action(String label,VoidCallback callback,{bool disabled=false})=>Padding(padding:const EdgeInsets.only(top:8),child:SizedBox(width:double.infinity,child:FilledButton(onPressed:disabled?null:callback,child:Text(label))));
  switch(module){
   case 'Palace':
    return [
     _hero('ROYAL HOUSEHOLD','${widget.playerRole} · ${widget.playerName}'),
     _card('Court and council','Advisers, officials, royal family and appointments',Icons.groups),
     _card('Dynasty register','${sim.dynastyMembers.length} recorded family member(s) · ${sim.dynastyMembers.where((member)=>member.isAlive).length} living',Icons.family_restroom),
     ...sim.dynastyMembers.map((member)=>_card(
      member.name,
      member.relationship+' · '+member.culture+' · '+(member.age==null?'Age not recorded':'Age '+member.age.toString())+(member.isDesignatedHeir?' · Designated heir':''),
      Icons.person,
      onTap:()=>_showNamedProfile(member.name,member.relationship+' · Dynasty',PoliticalRank.subject,biography:member.biography,traits:member.traits.isEmpty?const ['Family record']:member.traits),
     )),
     if(sim.dynastyMembers.length==1)_card('Household records','No spouse, children or other relatives have been recorded yet. Add individual family records in later dynasty stages; no relatives are invented for historical rulers.',Icons.info_outline),
     _card('Family and succession foundations','Marriage records: ${sim.marriageCount} · Child count: ${sim.children}',Icons.account_tree),
     action('Record a royal marriage',(){setState(sim.recordMarriage);close();}),
     action('Record a pregnancy announcement',(){if(!sim.spousePregnant)setState(sim.announcePregnancy);close();},disabled:sim.spousePregnant),
     _card('Palace service','Household service, duties, promotion and favour',Icons.workspace_premium),
     if(!isEmperor)_card('Imperial petition',sim.empire.imperialPetitionFiled?'Your request has been submitted.':'Ask the imperial council to recognise your claim to the imperial title.',Icons.workspace_premium),
     if(!isEmperor)action(sim.empire.imperialPetitionFiled?'Petition submitted':'Request imperial recognition',(){
      setState(()=>sim.empire.petitionForImperialTitle());
      if(sim.empire.imperialPetitionFiled)sim.record('Imperial petition submitted','The ruler has asked the imperial council to consider their claim to the imperial title.',NewsCategory.politics);
      close();
     },disabled:sim.empire.imperialPetitionFiled),
     if(!isEmperor)action(sim.empire.goldRequestFiled?'Gold request already made':'Request gold from your ruler',(){
      setState((){
       final granted=sim.empire.requestGoldFromRuler();
       if(granted)sim.treasury+=20;
       sim.record('Request to the ruler',granted?'The ruler granted a modest treasury allowance.':'The request was declined or could not be considered.',NewsCategory.diplomacy);
      });
      close();
     },disabled:sim.empire.goldRequestFiled),
    ];
   case 'People':
    return [
     action('Generate Yoruba court character',(){setState(()=>sim.addGeneratedPerson(culture:'yoruba',role:'Court visitor',rank:PoliticalRank.subject));close();}),
     action('Generate Arabic court character',(){setState(()=>sim.addGeneratedPerson(culture:'arabic',role:'Visiting envoy',rank:PoliticalRank.official));close();}),
     action('Generate East Asian court character',(){setState(()=>sim.addGeneratedPerson(culture:'east_asian',role:'Visiting scholar',rank:PoliticalRank.official));close();}),
     action('Generate European court character',(){setState(()=>sim.addGeneratedPerson(culture:'european',role:'Visiting noble',rank:PoliticalRank.noble));close();}),
     action('Generate Mesoamerican court character',(){setState(()=>sim.addGeneratedPerson(culture:'mesoamerican',role:'Visiting dignitary',rank:PoliticalRank.official));close();}),
     ...sim.people.where((p)=>!p.removedFromCourt).map((p)=>InkWell(
      onTap:()=>_showPersonDetails(p),
      borderRadius:BorderRadius.circular(14),
      child:Card(color:const Color(0xFF202E28),child:Padding(padding:const EdgeInsets.all(12),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
       CharacterPortrait(seed:p.name,size:62),const SizedBox(width:12),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Text(p.name,style:const TextStyle(fontWeight:FontWeight.bold)),Text('${p.role} · ${p.rank.name}',style:const TextStyle(color:muted,fontSize:11)),const SizedBox(height:8),
        _meter('Trust',p.stats.trust),_meter('Respect',p.stats.respect),_meter('Loyalty',p.stats.loyalty),_meter('Influence',p.stats.influence),
        const SizedBox(height:5),const Text('TAP TO VIEW FULL PROFILE',style:TextStyle(color:gold,fontSize:8,letterSpacing:1,fontWeight:FontWeight.bold))
       ]))
      ]))),
     )),
    ];
   case 'Territories':
    return [
     _card('Imperial authority','Unassigned conquered territory remains under the ruler until a title is granted.',Icons.account_balance),
     ...sim.empire.territories.map((t)=>Card(color:const Color(0xFF202E28),child:ListTile(
      leading:const Icon(Icons.location_city,color:gold),title:Text(t.name),
      onTap:()=>_showNamedProfile(t.ruler,'${t.rulerTitle} · Territorial ruler',PoliticalRank.king,biography:'The named office-holder responsible for the territory of ${t.city} in ${t.region}.'),
      subtitle:Text('${t.city} · Ruler: ${t.ruler} · ${t.barracks} barracks · ${t.dailyCoinYield} coin/day',style:const TextStyle(color:muted,fontSize:10)),
      trailing:isEmperor?FilledButton(onPressed:!sim.empire.canGrantTitle?null:(){
       setState((){
        sim.addGeneratedPerson(culture:'yoruba',role:'Appointed territorial ruler',rank:PoliticalRank.king);
        final newRuler=sim.people.last.name;
        sim.empire.grantRulership(t,newRuler);
        sim.record('Rulership granted','$newRuler received authority over ${t.city}.',NewsCategory.politics);
       });
       close();
      },child:const Text('Grant title')):null
     ))),
     _card('Title concentration','${sim.empire.heldTitles}/3 titles held · Concentration penalty: ${sim.empire.titleConcentrationPenalty}',Icons.warning_amber),
    ];
   case 'Heroes':
    return [
     const Text('Hire respected specialists. Their expertise can support journeys, trade or military planning.',style:TextStyle(color:muted,fontSize:12)),
     ...sim.empire.heroes.map((h)=>Card(color:const Color(0xFF202E28),child:ListTile(
      leading:CharacterPortrait(seed:h.name,size:48),title:Text(h.name),onTap:()=>_showNamedProfile(h.name,h.speciality,PoliticalRank.official,biography:'A recognised specialist known for ${h.speciality.toLowerCase()}. Reputation: ${h.reputation}.',traits:const ['Recognised specialist','Experienced','Independent reputation']),subtitle:Text('${h.speciality} · Reputation ${h.reputation} · Cost ${h.hireCost}',style:const TextStyle(color:muted,fontSize:10)),
      trailing:FilledButton(onPressed:h.hired||sim.treasury<h.hireCost?null:(){setState((){if(sim.empire.hireHero(h.name))sim.treasury-=h.hireCost;});close();},child:Text(h.hired?'Hired':'Hire'))
     ))),
    ];
   case 'Orders':
    return [
     _card('The Orders','Membership is a personal affiliation and does not automatically grant political office.',Icons.shield_moon),
     action(sim.empire.guildMembership[GuildKind.orders]!? 'Already joined':'Join the Orders',(){setState(()=>sim.empire.joinGuild(GuildKind.orders));close();},disabled:sim.empire.guildMembership[GuildKind.orders]??false),
    ];
   case 'Ancient Ones':
    return [
     _card('The Ancient Ones','An old society with its own traditions, influence and membership.',Icons.auto_awesome),
     action(sim.empire.guildMembership[GuildKind.ancientOnes]!? 'Already joined':'Seek membership',(){setState(()=>sim.empire.joinGuild(GuildKind.ancientOnes));close();},disabled:sim.empire.guildMembership[GuildKind.ancientOnes]??false),
    ];
   case 'Guild Hall':
    return [
     const Text('Guilds are independent organisations. Membership opens their services and relationships.',style:TextStyle(color:muted,fontSize:12)),
     ...GuildKind.values.map((g)=>_card(_guildName(g),sim.empire.guildMembership[g]??false?'Membership active':'Membership available',Icons.groups,onTap:(){setState(()=>sim.empire.joinGuild(g));close();})),
    ];
   case 'Trade Caravan':
    return [
     _gridStat('Territorial coin yield','${sim.empire.totalCoinYield} per day',Icons.monetization_on),
     _card('Local currencies','Each town may use its own coin, commodity money or barter; exchange values depend on local prosperity.',Icons.currency_exchange),
     _card('Trade agreements','${sim.activeTradeAgreements}/2 active agreements',Icons.handshake),
     action('Dispatch a trade caravan',(){setState((){sim.empire.activeExpeditions.add('Trade caravan to a neighbouring market');sim.record('Trade caravan dispatched','A caravan has departed for a neighbouring market. Its return will be recorded in the chronicles.',NewsCategory.economy);});close();}),
    ];
   case 'Diplomacy':
    return [
     _hero('FOREIGN COURTS','Independent rulers pursue their own interests. Build trust before negotiating lasting agreements.'),
     _gridStat('Available treasury','${sim.treasury} coin',Icons.account_balance),
     _gridStat('Trade agreements','${sim.activeTradeAgreements}/2 active',Icons.swap_horiz),
     _gridStat('Non-aggression pacts','${sim.activeMilitaryPacts}/1 active',Icons.handshake),
     _gridStat('AI-to-AI trade accords','${sim.activeAiTradeLinks}',Icons.swap_horiz),
     _gridStat('AI-to-AI non-aggression','${sim.activeAiNonAggressionPacts}',Icons.handshake),
     _gridStat('Active foreign wars','${sim.activeAiWars}',Icons.shield),
     _section('AUTONOMOUS FOREIGN WARS'),
     if(sim.aiWars.isEmpty)
      const Text('No foreign wars have been recorded. Rivalries and political disputes can escalate while the world simulation advances.',style:TextStyle(color:muted,fontSize:11,height:1.4)),
     ...sim.aiWars.reversed.take(12).map((war){
      final attacker=sim.aiRealmById(war.attacker);
      final defender=sim.aiRealmById(war.defender);
      return _card(
       '${attacker?.name??war.attacker} vs ${defender?.name??war.defender}',
       '${war.status==AiWarStatus.active?'ACTIVE · Progress ${war.progress}/100 · Phase ${war.phaseCount}':'${war.status.name.toUpperCase()} · ${war.settlement}'}\\nDispute: ${war.dispute}\\n${war.status==AiWarStatus.active?'Exhaustion ${war.attackerExhaustion} / ${war.defenderExhaustion}':'Truce: ${war.truceUntilDay>sim.day?'${war.truceUntilDay-sim.day} days remaining':'concluded'}'}',
       war.status==AiWarStatus.active?Icons.shield:Icons.handshake,
      );
     }),

     const Text('Relations are simulated political standings, not claims about documented diplomatic treaties in 1500. Agreements between independent courts are autonomous alternate-history outcomes.',style:TextStyle(color:muted,fontSize:11,height:1.4)),
     _section('DIPLOMACY BETWEEN FOREIGN COURTS'),
     ...sim.aiRealmRelations.where((relation)=>relation.tradeUntilDay>sim.day||relation.nonAggressionUntilDay>sim.day||relation.lastAction=='Rivalry deepens').take(12).map((relation){final first=sim.aiRealmById(relation.firstRealm);final second=sim.aiRealmById(relation.secondRealm);return _card('${first?.name??relation.firstRealm} ↔ ${second?.name??relation.secondRealm}','Trust ${relation.trust} · Grievance ${relation.grievance} · ${relation.lastAction} · ${relation.tradeUntilDay>sim.day?'Trade ${relation.tradeUntilDay-sim.day} days':relation.nonAggressionUntilDay>sim.day?'Non-aggression ${relation.nonAggressionUntilDay-sim.day} days':'No active treaty'}',Icons.public);}),
     ...sim.aiRealms.map((realm)=>Card(color:const Color(0xFF202E28),child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(realm.name,style:const TextStyle(fontWeight:FontWeight.w800)),
      Text('${realm.region} · Capital: ${realm.capital}',style:const TextStyle(color:muted,fontSize:10)),
      const SizedBox(height:8),
      _meter('Trust',realm.playerTrust),
      _meter('Grievance',realm.playerGrievance),
      Text('Court stability ${realm.stability} · Military readiness ${realm.military} · Policy: ${realm.lastAction.name}',style:const TextStyle(color:muted,fontSize:10)),
      Text(realm.tradeTreatyUntilDay>sim.day?'Trade treaty: ${realm.tradeTreatyUntilDay-sim.day} days remaining':realm.nonAggressionUntilDay>sim.day?'Non-aggression: ${realm.nonAggressionUntilDay-sim.day} days remaining':'No active bilateral treaty',style:const TextStyle(color:gold,fontSize:10)),
      if(realm.pendingDiplomaticOffer.isNotEmpty)...[
       const SizedBox(height:7),
       Text('FOREIGN PROPOSAL · ${realm.pendingDiplomaticOffer=='trade'?'ONE-YEAR TRADE TREATY':'SIX-MONTH NON-AGGRESSION PACT'} · ${realm.pendingOfferExpiresDay-sim.day} DAYS TO RESPOND',style:const TextStyle(color:gold,fontSize:9,fontWeight:FontWeight.w800)),
       Wrap(spacing:6,children:[
        FilledButton(onPressed:(realm.pendingDiplomaticOffer=='trade'?sim.activeTradeAgreements>=2:sim.activeMilitaryPacts>=1)?null:(){setState(()=>sim.respondToAiOffer(realm.id,accept:true));_autosave();},child:const Text('Accept proposal')),
        OutlinedButton(onPressed:(){setState(()=>sim.respondToAiOffer(realm.id,accept:false));_autosave();},child:const Text('Decline')),
       ]),
      ],
      Wrap(spacing:6,runSpacing:4,children:[
       OutlinedButton(onPressed:sim.treasury<20?null:(){setState(()=>sim.improveAiRelations(realm.id));_autosave();},child:const Text('Send delegation · 20')),
       OutlinedButton(onPressed:sim.treasury<30||sim.activeTradeAgreements>=2?null:(){setState(()=>sim.proposeAiTradeTreaty(realm.id));_autosave();},child:const Text('Propose trade · 30')),
       OutlinedButton(onPressed:sim.treasury<20||sim.activeMilitaryPacts>=1?null:(){setState(()=>sim.offerAiNonAggressionPact(realm.id));_autosave();},child:const Text('Non-aggression · 20')),
      ]),
     ])))),
    ];
   case 'Religion':
    return [
     _card('Personal faith','Current faith: ${sim.empire.playerReligion}',Icons.person),
     const Text('Adopting a faith changes your character. City conversion changes the faith record for the entire territory and may affect public support.',style:TextStyle(color:muted,fontSize:12)),
     ...sim.empire.religions.map((r)=>ListTile(
      title:Text(r.name),subtitle:Text(r.family,style:const TextStyle(color:muted,fontSize:10)),
      trailing:FilledButton(onPressed:(){
       setState(()=>sim.empire.changePlayerReligion(r.name));
       sim.record('Personal faith changed','${widget.playerName} adopted ${r.name}.',NewsCategory.family);
       close();
      },child:const Text('Adopt'))
     )),
     _section('CONVERT A WHOLE CITY'),
     ...sim.empire.territories.map((t)=>ExpansionTile(
      title:Text(t.city),subtitle:Text('Current faith: ${t.religion}',style:const TextStyle(color:muted,fontSize:10)),
      children:sim.empire.religions.map((r)=>ListTile(
       title:Text(r.name),subtitle:Text(r.family,style:const TextStyle(color:muted,fontSize:10)),
       trailing:TextButton(onPressed:(){
        setState(()=>sim.empire.updateCityFaith(t.id,r.name));
        sim.record('Religious change in ${t.city}','The whole city now records ${r.name}. Local tolerance and public support should be monitored.',NewsCategory.politics);
        close();
       },child:const Text('Convert city'))
      )).toList()
     )),
    ];
   case 'City Rankings':
    return [
     for(final metric in ['trade','government','war','overall'])...[
      _section(metric.toUpperCase()),
      ...sim.empire.leadersBy(metric).asMap().entries.map((entry)=>_card('${entry.key+1}. ${entry.value.city}','${entry.value.realm} · Trade ${entry.value.trade} · Government ${entry.value.governance} · Military ${entry.value.military} · Strategy ${entry.value.strategy}',Icons.leaderboard))
     ]
    ];
   case 'Expeditions':
    return [
     const Text('Choose an expedition. New routes and discoveries will be added to the chronicles.',style:TextStyle(color:muted,fontSize:12)),
     for(final route in ['Trans-Saharan scholarly route','Niger river trade journey','Indian Ocean maritime expedition'])_card(route,sim.empire.activeExpeditions.contains(route)?'Already dispatched':'Prepare an expedition',Icons.explore,onTap:(){setState(()=>sim.empire.activeExpeditions.add(route));sim.record('Expedition prepared',route,NewsCategory.economy);close();}),
    ];
   case 'Forge':
    return [
     _gridStat('Knowledge available','${sim.knowledge}',Icons.auto_awesome),
     ...sim.technologyLevels.entries.map((e)=>Card(color:const Color(0xFF202E28),child:ListTile(title:Text(e.key),subtitle:Text('Level ${e.value} · Upgrade cost: 5 knowledge',style:const TextStyle(color:muted,fontSize:10)),trailing:FilledButton(onPressed:sim.knowledge<5?null:(){setState(()=>sim.upgradeTechnology(e.key));close();},child:const Text('Upgrade'))))),
    ];
   case 'Claims & Council':
    return [
     const Text('A formal claim meeting must take place before a campaign. A claim can concern one city or one subordinate ruling territory. Claims last four years and can be prepared during a truce.',style:TextStyle(color:muted,fontSize:12)),
     action('File a claim on River market (city)',(){setState(()=>sim.filePoliticalClaim(target:'River market',opponentRealm:'Neighbouring Kingdom',scope:ClaimScope.city,basis:'Historic jurisdiction'));close();},disabled:sim.empire.claims.any((c)=>c.expiresDay>sim.day&&!c.campaignStarted&&(!c.resolved||c.accepted))),
     action('File a claim on Frontier town (ruling territory)',(){setState(()=>sim.filePoliticalClaim(target:'Frontier town',opponentRealm:'Neighbouring Kingdom',scope:ClaimScope.rulingTerritory,basis:'Dynastic and political claim'));close();},disabled:sim.empire.claims.any((c)=>c.expiresDay>sim.day&&!c.campaignStarted&&(!c.resolved||c.accepted))),
     ...sim.empire.claims.map((claim)=>Card(color:const Color(0xFF202E28),child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text('${claim.label}: ${claim.target}',style:const TextStyle(fontWeight:FontWeight.bold)),
      Text('Opponent: ${claim.opponentRealm} · Expires day ${claim.expiresDay} · ${claim.meetingHeld?'Meeting held':'Meeting required'} ·  ${claim.campaignStarted?'Campaign started':claim.resolved?(claim.accepted?'Accepted':'Rejected'):'Unresolved'} · ${sim.day<sim.empire.truceEndDay(claim.opponentRealm)?'Truce: ${sim.empire.truceEndDay(claim.opponentRealm)-sim.day} days remaining':'No active truce'}',style:const TextStyle(color:muted,fontSize:10)),
      if(!claim.meetingHeld)action('Hold claim meeting',(){setState(()=>sim.holdPoliticalMeeting(claim.id));close();}),
      if(claim.meetingHeld&&!claim.resolved)action('Council accepts claim',(){setState(()=>sim.resolvePoliticalClaim(claim.id,accepted:true));close();}),
      if(claim.meetingHeld&&!claim.resolved)action('Council rejects claim',(){setState(()=>sim.resolvePoliticalClaim(claim.id,accepted:false));close();}),
      if(claim.accepted&&!claim.campaignStarted)action('Launch campaign when truce ends',(){final launched=sim.launchClaimedCampaign(claim.id);if(launched)sim.record('Campaign authorised','The approved claim has moved into a campaign.',NewsCategory.war);close();},disabled:sim.day<sim.empire.truceEndDay(claim.opponentRealm)),
     ])))),
    ];
   case 'Tournaments':
    return [
     _card('Tournament grounds','A public gathering for skill, reputation and introductions to nobles and visiting rulers.',Icons.emoji_events),
     action('Attend a tournament',(){setState(()=>sim.record('Tournament attended','Your character attended a public tournament and gained a little renown among the gathered court.',NewsCategory.family));close();}),
    ];
   case 'Promenade':
    return [
     _card('Public promenade','Walk through a public gathering place, meet residents and build personal relationships.',Icons.directions_walk),
     action('Spend time among the people',(){setState(()=>sim.stability=(sim.stability+1).clamp(0,100));sim.record('Public promenade','The ruler spent time among the people and heard local concerns.',NewsCategory.politics);close();}),
    ];
   case 'The Witch':
    return [
     _card('The Witch','A fictional court lorekeeper whose stories, rumours and historical knowledge can influence court opinion.',Icons.auto_awesome),
     action('Consult the lorekeeper',(){setState(()=>sim.knowledge+=1);sim.record('Court lore consulted','A fragment of old knowledge was added to the royal archive.',NewsCategory.intrigue);close();}),
    ];
   case 'Law & Justice':
    return [
     _card('Four-year review','Law is reviewed every four in-game years. The review is currently ${sim.lawReviewDue?'due':'not due'}.',Icons.gavel),
     action('Review laws',(){setState(sim.reviewLaws);close();},disabled:!sim.lawReviewDue),
    ];
   default:
    return [_card('The Witch','A fictional court figure associated with folklore, rumours and old knowledge.',Icons.auto_awesome),action('Consult the court lorekeeper',(){setState((){sim.knowledge+=1;sim.record('Court lore consulted','A fragment of old knowledge was added to the royal archive.',NewsCategory.intrigue);});close();})];
  }
 }

 Widget _army()=>_list('ARMY & COMMAND','Your forces depend on barracks, rank, generals and loyalty',[
  _hero('MILITARY ORGANISATION','${sim.empire.territories.fold<int>(0,(n,t)=>n+t.garrisonCapacity)} garrison capacity across governed settlements'),
  _section('LIVING WORLD · INDEPENDENT REALMS'),
  _card('${sim.aiRealms.length} autonomous political courts','Neighbouring polities manage their own treasury, food reserves, stability, military investment and trade priorities every in-game month. AI rulers are simulation actors, not asserted historical biographies.',Icons.public),
  _gridStat('Stable courts','${sim.stableAiRealms}',Icons.account_balance),
  ...sim.aiRealms.take(8).map((realm)=>_card(realm.name,'${realm.region} · Stability ${realm.stability} · Treasury ${realm.treasury} · Latest policy: ${realm.lastAction.name}',Icons.account_balance_outlined)),

  _gridStat('Army groups','${sim.empire.territories.fold<int>(0,(n,t)=>n+t.barracks)}',Icons.shield),
  ...sim.empire.subordinateRulerCounts.entries.map((e)=>_card('${e.key}','${e.value} subordinate ruler army groups',Icons.groups)),
  _gridStat('Generals','${sim.empire.generals.length}',Icons.military_tech),
  ...sim.empire.generals.map((g)=>_card(g.name,'Skill ${g.skill} · Army groups ${g.armyGroups} · Salary ${g.salary}/month',Icons.person,onTap:()=>_showNamedProfile(g.name,'General · Military leadership',PoliticalRank.commander,biography:'A serving general responsible for coordinating ${g.armyGroups} army group(s). Current skill rating: ${g.skill}.',traits:const ['Military experience','Command responsibility','Strategic judgement']))),
  FilledButton.icon(onPressed:sim.treasury<180?null:(){setState((){if(sim.empire.recruitGeneral(WorldNameRegistry.fullNameFor('yoruba',100+sim.empire.generals.length),sim.treasury))sim.treasury-=180;});},icon:const Icon(Icons.person_add),label:const Text('Recruit general · 180 coin')),
  _section('BARRACKS & LOCAL FORCES'),
  ...sim.empire.territories.map((t)=>_card(t.city,'${t.ruler} · ${t.barracks} barracks · capacity ${t.garrisonCapacity} · military ${t.militaryScore}',Icons.location_city,onTap:()=>_showNamedProfile(t.ruler,'${t.rulerTitle} · Territorial ruler',PoliticalRank.king,biography:'The named office-holder responsible for ${t.city} in ${t.region}.'))),
  _section('COMMANDER EDUCATION'),
  _card('Military studies','The player may study leadership and strategy for two to four years.',Icons.school),
  for(final years in [2,3,4])FilledButton(onPressed:()=>setState(()=>sim.empire.startSkillTraining(skill:'Player military studies $years-year',day:sim.day,years:years)),child:Text('Study military leadership · $years years')),
  _section('ELITE TRAINING'),
  _card('Training rule',isEmperor?'Imperial rulers can train elite army formations over 2–4 years.':'Kings and lesser rulers may train elite city guards; imperial elite formations are reserved for the emperor.',Icons.school),
  for(final years in [2,3,4])FilledButton(onPressed:()=>setState(()=>sim.empire.trainElite(unitName:isEmperor?'Imperial elite squad ${years}y':'Elite city guard ${years}y',day:sim.day,years:years,emperor:isEmperor)),child:Text('Begin $years-year elite training')),
  ...sim.empire.training.map((t)=>_card(t.name,t.completed?'Training complete':'Started day ${t.startedDay} · ${t.yearsRequired} years',t.completed?Icons.verified:Icons.hourglass_top)),
  _section('INTERNAL POLITICAL PRESSURE'),
  _card('Ruler relationships','A king may face an internal challenge if a subordinate ruler loses loyalty or refuses cooperation.',Icons.warning_amber),
  _card('Army loyalty','A ruler with strained relations may refuse an imperial campaign, but an outside threat to their own city forces a defensive decision.',Icons.groups),
   FilledButton.icon(onPressed:sim.internalConflicts.any((c)=>!c.resolved)?null:()=>setState(sim.startInternalConflict),icon:const Icon(Icons.warning_amber),label:const Text('Simulate internal ruler conflict')),
   ...sim.internalConflicts.map((conflict)=>Card(color:panel,child:Padding(padding:const EdgeInsets.all(12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('${conflict.ruler} challenges ${conflict.challenger}',style:const TextStyle(fontWeight:FontWeight.bold)),Text('Started on day ${conflict.day} · ${conflict.resolved?'Resolved':'Unresolved'}',style:const TextStyle(color:muted,fontSize:10)),if(!conflict.resolved)Wrap(spacing:8,children:[TextButton(onPressed:()=>setState(()=>sim.settleInternalConflict(negotiated:true)),child:const Text('Negotiate settlement')),TextButton(onPressed:()=>setState(()=>sim.settleInternalConflict(negotiated:false)),child:const Text('Contain dispute'))])])))),
  _section('CLAIM COUNCIL'),
  _card('War requires a recognised claim','Open Kingdom → Claims & Council. No campaign begins before the claim meeting and approval.',Icons.gavel),
  FilledButton.icon(onPressed:()=>_openKingdomModule('Claims & Council'),icon:const Icon(Icons.gavel),label:const Text('Open claim council')),
  if(sim.wars.isNotEmpty)...[
   _section('WAR & PEACE'),
   _card('Strategic conflict rules','Wars begin through an approved political claim. Resolve each campaign through strategic engagements or negotiate a treaty. Outcomes affect treasury, stability and territorial control.',Icons.gavel),
   ...sim.wars.asMap().entries.map((entry){final index=entry.key;final w=entry.value;final active=w.isActive;return Card(color:panel,child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    Text('${w.city.toUpperCase()} · ${w.status.name.replaceAll('attackerVictory','ATTACKER VICTORY').replaceAll('defenderVictory','DEFENDER VICTORY').replaceAll('negotiatedPeace','PEACE TREATY').replaceAll('active','ACTIVE')}',style:const TextStyle(color:gold,fontWeight:FontWeight.w900)),
    const SizedBox(height:5),Text('${w.attacker} vs ${w.defender}',style:const TextStyle(fontWeight:FontWeight.w700)),
    const SizedBox(height:8),Text('Campaign progress · ${w.progress}%'),LinearProgressIndicator(value:w.progress/100,minHeight:7),
    const SizedBox(height:5),Text('Strategic strength · ${w.attackerStrength} / ${w.defenderStrength}     War exhaustion · ${w.warExhaustion}%',style:const TextStyle(color:muted,fontSize:11)),
    Text('Supply ${w.supply}% · Morale ${w.morale}% · Public support ${w.warSupport}% · Strategic phases ${w.engagements}',style:const TextStyle(color:muted,fontSize:11)),
    Text('Justification: ${w.justification} · Settlement: ${w.settlement}',style:const TextStyle(color:muted,fontSize:10)),
    Text('Started on day ${w.startedDay}',style:const TextStyle(color:muted,fontSize:10)),
    if(active)Wrap(spacing:8,runSpacing:4,children:[
     FilledButton.icon(onPressed:sim.treasury<35?null:(){setState(()=>sim.resolveWarEngagement(index));_autosave();},icon:const Icon(Icons.flag),label:const Text('Resolve strategic phase · 35 coin + 30 days')),
     OutlinedButton.icon(onPressed:(){setState(()=>sim.negotiatePeaceWithTerms(index,settlement:PeaceSettlement.statusQuo));_autosave();},icon:const Icon(Icons.handshake),label:const Text('Negotiate status quo')),
     OutlinedButton.icon(onPressed:w.progress<35?null:(){setState(()=>sim.negotiatePeaceWithTerms(index,settlement:PeaceSettlement.reparations));_autosave();},icon:const Icon(Icons.payments),label:const Text('Demand reparations · requires 35% progress')),
     OutlinedButton.icon(onPressed:w.progress<65?null:(){setState(()=>sim.negotiatePeaceWithTerms(index,settlement:PeaceSettlement.territorialConcession));_autosave();},icon:const Icon(Icons.flag_circle),label:const Text('Seek territorial concession · requires 65% progress')),
    ]),
   ])));}),
  ],
 ]);

 Widget _plots()=>_list('PLOTS & INTELLIGENCE','Political schemes are abstract game events. Skill and evidence determine what becomes known.',[
  _hero('THE SHADOW NETWORK','Spies, rumours, secret societies and political influence'),
  _card('Spy network guild',sim.empire.guildMembership[GuildKind.spyNetwork]??false?'Membership active':'Join the network to recruit agents',Icons.visibility),
  FilledButton.icon(onPressed:()=>setState(()=>sim.empire.joinGuild(GuildKind.spyNetwork)),icon:const Icon(Icons.group_add),label:const Text('Join spy network')),
  _section('SPY AGENTS'),
  ...sim.empire.spies.map((spy)=>_card(spy.name,'Cover: ${spy.cover} · Intelligence skill ${spy.skill}',Icons.person_search,onTap:()=>_showNamedProfile(spy.name,'Intelligence agent',PoliticalRank.official,biography:'An intelligence specialist operating under the public cover of ${spy.cover}. Skill rating: ${spy.skill}.',traits:const ['Observant','Discreet','Resourceful']))),
  FilledButton.icon(onPressed:sim.treasury<50?null:(){setState((){if(sim.empire.hireSpy(WorldNameRegistry.fullNameFor('yoruba',120+sim.empire.spies.length),'Travelling artisan',35))sim.treasury-=50;});},icon:const Icon(Icons.person_add),label:const Text('Recruit a spy · 50 coin')),
  _section('POLITICAL PLOTS'),
  _card('Your detection skill','${sim.playerDetection}/100 · Stronger intelligence reveals more information.',Icons.visibility),
  _card('Rival scheme',sim.rivalPlotDiscovered?'A political scheme has been exposed.':'The identity of any suspected plotter remains uncertain.',Icons.psychology),
  FilledButton.icon(onPressed:sim.rivalPlotActive?null:()=>setState(sim.generateRivalPlot),icon:const Icon(Icons.person_search),label:const Text('Generate hidden political scheme')),
  FilledButton.icon(onPressed:!sim.rivalPlotActive||sim.rivalPlotDiscovered?null:()=>setState(sim.investigatePlot),icon:const Icon(Icons.manage_search),label:const Text('Investigate rumours')),
  FilledButton.icon(onPressed:()=>setState(()=>sim.record('Rumours spread','A court rumour has entered political circulation. Its truth and source are uncertain.',NewsCategory.intrigue)),icon:const Icon(Icons.campaign),label:const Text('Spread a rumour')),
  _section('RUMOURS ABOUT A PERSON'),
  ...sim.people.where((p)=>!p.removedFromCourt).map((p)=>OutlinedButton.icon(onPressed:()=>setState(()=>sim.record('Rumour about ${p.name}','A rumour concerning ${p.name} is circulating in court. Its truth and source are uncertain.',NewsCategory.intrigue)),icon:const Icon(Icons.chat_bubble_outline),label:Text('Spread rumour about ${p.name}'))),
  FilledButton.icon(onPressed:()=>setState(()=>sim.record('Court unrest','A political influence campaign has increased tension among rival factions.',NewsCategory.intrigue)),icon:const Icon(Icons.waves),label:const Text('Stir political unrest')),
  if(sim.rivalPlotDiscovered)_card('Exposed figure',sim.rivalPlotter,Icons.warning_amber,onTap:()=>_showNamedProfile(sim.rivalPlotter,'Court figure',PoliticalRank.king,biography:'A court figure whose identity became known during an investigation.')),
  _section('SECRET SOCIETIES'),
  _card('The Orders',sim.empire.guildMembership[GuildKind.orders]??false?'You are a member':'Membership not yet secured',Icons.shield_moon,onTap:()=>_openKingdomModule('Orders')),
  _card('The Ancient Ones',sim.empire.guildMembership[GuildKind.ancientOnes]??false?'You are a member':'Membership not yet secured',Icons.auto_awesome,onTap:()=>_openKingdomModule('Ancient Ones')),
 ]);

 Widget _news()=>_list('CHRONICLES','News from your court and the wider world',[
  _hero('THE ROYAL CHRONICLE','Year ${sim.year} · Day ${sim.dayOfYear}'),
  if(sim.news.isEmpty)const Card(child:Padding(padding:EdgeInsets.all(18),child:Text('The world is quiet. Political decisions, family events, trade and campaigns will appear here.')))
  else ...sim.news.map((n)=>Card(color:panel,child:ListTile(leading:Icon(_newsIcon(n.category),color:gold),title:Text(n.title),subtitle:Text('Day ${n.day} · ${n.detail}',style:const TextStyle(color:muted,fontSize:11)))))
 ]);

 Widget _list(String title,String subtitle,List<Widget> children)=>ListView(padding:const EdgeInsets.all(14),children:[
  Text(title,style:const TextStyle(fontSize:20,fontWeight:FontWeight.w900)),
  const SizedBox(height:4),Text(subtitle,style:const TextStyle(color:muted,fontSize:12)),
  const SizedBox(height:14),...children
 ]);
 Widget _hero(String a,String b)=>Container(width:double.infinity,padding:const EdgeInsets.all(18),decoration:BoxDecoration(borderRadius:BorderRadius.circular(18),gradient:const LinearGradient(colors:[Color(0xFF29483B),Color(0xFF17251F)])),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
  Text(a,style:const TextStyle(color:gold,fontWeight:FontWeight.bold,letterSpacing:1.3)),
  const SizedBox(height:5),Text(b,style:const TextStyle(fontSize:18,fontWeight:FontWeight.bold))
 ]));
 Widget _stat(String a,String b,IconData i)=>SizedBox(width:MediaQuery.sizeOf(context).width/2-22,child:Card(color:panel,child:ListTile(dense:true,leading:Icon(i,color:gold),title:Text(b,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(a,style:const TextStyle(color:muted,fontSize:10)))));
 Widget _gridStat(String a,String b,IconData i)=>Card(color:panel,child:ListTile(leading:Icon(i,color:gold),title:Text(b,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(a,style:const TextStyle(color:muted,fontSize:11))));
 Widget _section(String s)=>Padding(padding:const EdgeInsets.fromLTRB(3,16,3,5),child:Text(s,style:const TextStyle(color:gold,fontWeight:FontWeight.bold,letterSpacing:1.2,fontSize:11)));
 Widget _kingdomGrid(List<Widget> children)=>GridView.count(
  crossAxisCount:2,shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),
  crossAxisSpacing:8,mainAxisSpacing:8,childAspectRatio:1.48,children:children,
 );
 Widget _kingdomChip(String title,String subtitle,IconData icon,{VoidCallback? onTap})=>Material(
  color:panel,borderRadius:BorderRadius.circular(13),
  child:InkWell(onTap:onTap,borderRadius:BorderRadius.circular(13),child:Container(
   padding:const EdgeInsets.all(11),
   decoration:BoxDecoration(borderRadius:BorderRadius.circular(13),border:Border.all(color:Colors.white.withValues(alpha:.07))),
   child:Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
    Row(children:[Icon(icon,color:gold,size:19),const Spacer(),const Icon(Icons.arrow_outward,color:muted,size:13)]),
    Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
     Text(title,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w800)),
     const SizedBox(height:3),
     Text(subtitle,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(color:muted,fontSize:9,height:1.2)),
    ])
   ]),
  )),
 );
 Widget _card(String a,String b,IconData i,{VoidCallback? onTap})=>Card(color:panel,child:ListTile(onTap:onTap,leading:Icon(i,color:gold),title:Text(a),subtitle:Text(b,style:const TextStyle(color:muted,fontSize:11)),trailing:onTap==null?null:const Icon(Icons.chevron_right)));
 Widget _meter(String s,int v)=>Padding(padding:const EdgeInsets.only(bottom:5),child:Row(children:[
  SizedBox(width:68,child:Text(s,style:const TextStyle(color:muted,fontSize:10))),
  Expanded(child:LinearProgressIndicator(value:v/100,minHeight:5,backgroundColor:Colors.white10,color:gold)),
  const SizedBox(width:8),Text('$v',style:const TextStyle(fontSize:10))
 ]));
 String _guildName(GuildKind g)=>switch(g){
  GuildKind.orders=>'The Orders',GuildKind.ancientOnes=>'The Ancient Ones',GuildKind.guildHall=>'Guild Hall',
  GuildKind.tradeCaravan=>'Trade Caravan',GuildKind.witchCircle=>'The Witch',GuildKind.forge=>'The Forge',GuildKind.spyNetwork=>'Spy Network'
 };
 IconData _newsIcon(NewsCategory c)=>switch(c){
  NewsCategory.politics=>Icons.account_balance,NewsCategory.diplomacy=>Icons.handshake,NewsCategory.family=>Icons.family_restroom,
  NewsCategory.war=>Icons.shield,NewsCategory.economy=>Icons.store,NewsCategory.intrigue=>Icons.visibility
 };
}

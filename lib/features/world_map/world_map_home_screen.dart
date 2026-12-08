import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../game/phase_five_simulation.dart';
import '../character/character_creation_screen.dart';

class WorldMapHomeScreen extends StatefulWidget {
 const WorldMapHomeScreen({super.key, this.playerName='New Ruler', this.startingPolity='Oyo polity', this.playerRole='Ruler'});
 final String playerName,startingPolity,playerRole;
 @override State<WorldMapHomeScreen> createState()=>_WorldMapHomeScreenState();
}
class _WorldMapHomeScreenState extends State<WorldMapHomeScreen>{
 final MapController map=MapController();
 late final PhaseFiveState sim=PhaseFiveState(playerName:widget.playerName,startingPolity:widget.startingPolity,playerRole:widget.playerRole);
 HistoricalState? selected;
 Timer? clock; int tab=0;
 @override void initState(){super.initState();clock=Timer.periodic(const Duration(seconds:1),(_){if(mounted)setState((){for(var i=0;i<sim.speed;i++){sim.advanceDay();}});});}
 @override void dispose(){clock?.cancel();map.dispose();super.dispose();}
 static const gold=Color(0xFFD8B56D), panel=Color(0xFF18231F), muted=Color(0xFF9BA79F);
 @override Widget build(BuildContext context)=>Scaffold(
  backgroundColor:const Color(0xFF0D1512),
  appBar:AppBar(title:const Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('THE LIVING WORLD',style:TextStyle(fontSize:13,fontWeight:FontWeight.w800,letterSpacing:1.6)),Text('HISTORICAL ATLAS · 1500 AD',style:TextStyle(fontSize:9,color:gold,letterSpacing:1.2))]),actions:[
   PopupMenuButton<int>(tooltip:'Simulation speed',onSelected:(v)=>setState(()=>sim.speed=v),itemBuilder:(_)=>[const PopupMenuItem(value:1,child:Text('1× · 1 day / second')),const PopupMenuItem(value:3,child:Text('3× · 3 days / second')),const PopupMenuItem(value:5,child:Text('5× · 5 days / second'))],child:Padding(padding:const EdgeInsets.symmetric(horizontal:14),child:Center(child:Text('${sim.speed}×',style:const TextStyle(color:gold,fontWeight:FontWeight.bold))))),
   IconButton(onPressed:()=>setState(()=>sim.advanceDay()),icon:const Icon(Icons.skip_next),tooltip:'Advance one day')
  ]),
  body:SafeArea(child:IndexedStack(index:tab,children:[_mapPage(),_dashboard(),_people(),_family(),_diplomacy(),_war(),_intrigue(),_news(),_technology()])),
  bottomNavigationBar:NavigationBar(backgroundColor:panel,selectedIndex:tab,onDestinationSelected:(v)=>setState(()=>tab=v),labelBehavior:NavigationDestinationLabelBehavior.onlyShowSelected, destinations:const[
   NavigationDestination(icon:Icon(Icons.public),label:'Map'),NavigationDestination(icon:Icon(Icons.dashboard),label:'Realm'),NavigationDestination(icon:Icon(Icons.groups),label:'People'),NavigationDestination(icon:Icon(Icons.family_restroom),label:'Family'),NavigationDestination(icon:Icon(Icons.handshake),label:'Diplomacy'),NavigationDestination(icon:Icon(Icons.shield),label:'War'),NavigationDestination(icon:Icon(Icons.visibility),label:'Intrigue'),NavigationDestination(icon:Icon(Icons.newspaper),label:'News'),NavigationDestination(icon:Icon(Icons.science),label:'Tech')]));
 Widget _mapPage()=>Column(children:[
  Padding(padding:const EdgeInsets.fromLTRB(14,10,14,8),child:Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('EXPLORE THE WORLD',style:TextStyle(color:gold,fontSize:10,letterSpacing:1.5,fontWeight:FontWeight.bold)),Text('Year ${sim.year} · Day ${sim.dayOfYear}',style:const TextStyle(fontSize:20,fontWeight:FontWeight.w800))])),TextButton.icon(onPressed:(){map.move(const LatLng(18,8),1.5);},icon:const Icon(Icons.center_focus_strong),label:const Text('Reset'))])),
  Expanded(child:ClipRRect(borderRadius:BorderRadius.circular(16),child:FlutterMap(mapController:map,options:const MapOptions(initialCenter:LatLng(18,8),initialZoom:1.5,minZoom:1,maxZoom:10),children:[
   TileLayer(urlTemplate:'https://tile.openstreetmap.org/{z}/{x}/{y}.png',userAgentPackageName:'com.example.african_empires'),
   MarkerLayer(markers:historicalStates1500.map((s)=>Marker(point:LatLng(s.lat,s.lon),width:136,height:56,child:GestureDetector(onTap:(){setState(()=>selected=s);},child:Column(mainAxisSize:MainAxisSize.min,children:[Container(padding:const EdgeInsets.symmetric(horizontal:7,vertical:4),decoration:BoxDecoration(color:const Color(0xEE17221D),borderRadius:BorderRadius.circular(7),border:Border.all(color:selected?.id==s.id?gold:Colors.white30)),child:Text(s.name,textAlign:TextAlign.center,maxLines:2,overflow:TextOverflow.ellipsis,style:const TextStyle(fontSize:9,fontWeight:FontWeight.bold))),const Icon(Icons.location_on,color:gold,size:18)])))).toList()),
   if(sim.wars.isNotEmpty) MarkerLayer(markers:sim.wars.map((war)=>Marker(point:LatLng(war.lat,war.lon),width:92,height:52,child:GestureDetector(onTap:()=>setState(()=>tab=5),child:Column(children:[Container(padding:const EdgeInsets.all(5),decoration:BoxDecoration(color:Colors.red.shade900,borderRadius:BorderRadius.circular(7)),child:const Icon(Icons.warning_amber,color:Colors.white,size:17)),const Text('UNDER ATTACK',style:TextStyle(color:Colors.redAccent,fontSize:8,fontWeight:FontWeight.bold))])))).toList())
  ]))),
  if(selected!=null)Container(width:double.infinity,margin:const EdgeInsets.fromLTRB(12,8,12,10),padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:panel,borderRadius:BorderRadius.circular(14),border:Border.all(color:gold.withValues(alpha:.5))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
   Row(children:[Expanded(child:Text(selected!.name,style:const TextStyle(fontWeight:FontWeight.w800,fontSize:17))),IconButton(onPressed:()=>setState(()=>selected=null),icon:const Icon(Icons.close))]),
   Text('${selected!.region} · Capital/centre: ${selected!.capital}',style:const TextStyle(color:muted,fontSize:11)),
   const SizedBox(height:5),Text('${selected!.rulerTitle} · ${selected!.yearNote}',style:const TextStyle(color:muted,fontSize:10)),
   const SizedBox(height:9),SizedBox(width:double.infinity,child:FilledButton.icon(onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>CharacterCreationScreen(startingPolity:selected!.name))),icon:const Icon(Icons.flag),label:Text('START IN ${selected!.name.toUpperCase()}')))
  ]))
 ]);
 Widget _dashboard()=>_list('REALM MANAGEMENT','Your political, economic and institutional overview',[
  _hero('YEAR ${sim.year} · DAY ${sim.dayOfYear}','${sim.playerName} · ${sim.playerRole} of ${sim.startingPolity}'),
  _gridStat('Treasury','${sim.treasury}',Icons.account_balance),_gridStat('Food reserves','${sim.food}',Icons.grass),_gridStat('Stability','${sim.stability}/100',Icons.balance),_gridStat('Knowledge','${sim.knowledge}',Icons.auto_stories),
  _section('GOVERNMENT & SOCIETY'),_card('Royal Court','Ruler, advisers, household and appointments',Icons.account_balance),_card('Territories','Kingdoms, provinces, cities and local authorities',Icons.map),_card('Population','Communities, occupations and settlement growth',Icons.groups),
  _section('DEVELOPMENT'),_card('Technology','Research and upgrade six period-aware knowledge branches',Icons.science,onTap:()=>setState(()=>tab=8)),_card('Agriculture & Industry','Farms, workshops, storage and production',Icons.agriculture),_card('Education','Scholars, institutions and knowledge exchange',Icons.school),_card('Law & Justice',sim.lawReviewDue?'Four-year review is due':'Next review in ${(1460-(sim.day-sim.lawsLastReviewedDay))} days',Icons.gavel,onTap:sim.lawReviewDue?(){setState(sim.reviewLaws);}:null),
  _section('WORLD SYSTEMS'),_card('War campaigns','Conflicts, allies, affected cities and peace talks',Icons.shield,onTap:()=>setState(()=>tab=5)),_card('Marriage & succession','Royal households, heirs and dynastic ties',Icons.family_restroom,onTap:()=>setState(()=>tab=3)),_card('Intrigue & politics','Hidden schemes, suspicion and political exposure',Icons.visibility,onTap:()=>setState(()=>tab=6))
 ]);
 Widget _people()=>_list('PEOPLE & RELATIONSHIPS','Every important character has independent attributes',[
  ...sim.people.map((p)=>Card(color:panel,child:Padding(padding:const EdgeInsets.all(14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(p.name,style:const TextStyle(fontSize:16,fontWeight:FontWeight.bold)),Text('${p.role} · ${p.rank.name}',style:const TextStyle(color:muted,fontSize:11)),const SizedBox(height:10),_meter('Trust',p.stats.trust),_meter('Respect',p.stats.respect),_meter('Loyalty',p.stats.loyalty),_meter('Influence',p.stats.influence),_meter('Ambition',p.stats.ambition),_meter('Legitimacy',p.stats.legitimacy),_meter('Intelligence',p.stats.intelligence)])))),
 ]);
 Widget _family()=>_list('FAMILY & SUCCESSION','Dynastic ties and household events',[
  _card('Royal household','Marriage links: ${sim.marriageCount} · Children: ${sim.children}',Icons.family_restroom),
  FilledButton.icon(onPressed:()=>setState(sim.recordMarriage),icon:const Icon(Icons.favorite),label:const Text('Record royal marriage')),
  _card('Pregnancy','${sim.spousePregnant?'An expected child is recorded':'No pregnancy currently recorded'}',Icons.child_friendly),
  FilledButton.icon(onPressed:sim.spousePregnant?null:()=>setState(sim.announcePregnancy),icon:const Icon(Icons.notifications_active),label:const Text('Record pregnancy announcement')),
  _card('Succession','Heirs, legitimacy, claims and recognition by political institutions',Icons.account_tree),
 ]);
 Widget _diplomacy()=>_list('DIPLOMACY & AGREEMENTS','Player-state limits apply; personal relationships are unrestricted',[
  _card('Trade agreements','${sim.activeTradeAgreements} / 2 active agreements',Icons.swap_horiz),
  FilledButton(onPressed:sim.activeTradeAgreements>=2?null:()=>setState(()=>sim.signTrade()),child:const Text('Establish trade agreement')),
  _card('Military pact','${sim.activeMilitaryPacts} / 1 active pact',Icons.shield),
  FilledButton(onPressed:sim.activeMilitaryPacts>=1?null:()=>setState(()=>sim.signMilitaryPact()),child:const Text('Establish military pact')),
  _card('Political relationships','Recognition, obligations, loyalty, grievances and personal trust',Icons.handshake)
 ]);
 Widget _war()=>_list('WAR CAMPAIGNS','Active campaigns and affected settlements',[
  if(sim.wars.isEmpty) _card('Campaign overview','No active campaign has been recorded yet.',Icons.shield),
  if(sim.wars.isEmpty) FilledButton.icon(onPressed:(){final home=historicalStates1500.firstWhere((s)=>s.name==sim.startingPolity,orElse:()=>historicalStates1500.first);setState(()=>sim.startCampaign(home));},icon:const Icon(Icons.flag),label:const Text('Start a sandbox war campaign')),
  ...sim.wars.map((war)=>_card('${war.city} · UNDER ATTACK','${war.attacker} vs ${war.defender}',Icons.location_city)),
  _card('Peace & settlement','Negotiations, ceasefires and post-conflict recovery.',Icons.handshake)
 ]);
 Widget _intrigue()=>_list('INTRIGUE & POLITICAL INTELLIGENCE','Some character attributes remain hidden until your intelligence is strong enough',[
  _card('Your detection skill','${sim.playerDetection}/100 · Better detection improves the chance of recognising concealed political schemes.',Icons.visibility),
  _card('Political plots',sim.rivalPlotDiscovered?'A political scheme has been exposed.':'No confirmed plotter is known to you.',Icons.psychology),
  FilledButton.icon(onPressed:sim.rivalPlotActive?null:()=>setState(sim.generateRivalPlot),icon:const Icon(Icons.person_search),label:const Text('Generate hidden political scheme')),
  FilledButton.icon(onPressed:!sim.rivalPlotActive||sim.rivalPlotDiscovered?null:()=>setState(sim.investigatePlot),icon:const Icon(Icons.manage_search),label:const Text('Investigate political rumours')),
  if(sim.rivalPlotDiscovered) _card('Exposed figure',sim.rivalPlotter,Icons.warning_amber),
  FilledButton.icon(onPressed:()=>setState(()=>sim.raiseThroneClaim('Provincial King','dynastic and political recognition',62)),icon:const Icon(Icons.account_tree),label:const Text('Simulate a throne claim')),
  ...sim.throneClaims.map((claim)=>_card(claim.claimant,'${claim.basis} · Support ${claim.support}/100',Icons.account_balance)),
 ]);
 Widget _technology()=>_list('TECHNOLOGY & KNOWLEDGE','Spend 5 knowledge points to improve a branch. Effects will be connected to production and institutions as those systems are implemented.',[
  _gridStat('Available knowledge','${sim.knowledge}',Icons.auto_awesome),
  ...sim.technologyLevels.entries.map((entry)=>Card(color:panel,child:ListTile(leading:const Icon(Icons.science,color:gold),title:Text(entry.key),subtitle:Text('Level ${entry.value} · Cost: 5 knowledge',style:const TextStyle(color:muted,fontSize:11)),trailing:FilledButton(onPressed:sim.knowledge<5?null:()=>setState(()=>sim.upgradeTechnology(entry.key)),child:const Text('Upgrade'))))),
 ]);
 Widget _news()=>_list('WORLD NEWS','A dated record of events across the simulation',[
  if(sim.news.isEmpty)const Card(child:Padding(padding:EdgeInsets.all(18),child:Text('The world is quiet. Events will appear here as the simulation advances.')))
  else ...sim.news.map((n)=>Card(color:panel,child:ListTile(leading:Icon(_newsIcon(n.category),color:gold),title:Text(n.title),subtitle:Text('Day ${n.day} · ${n.detail}',style:const TextStyle(color:muted,fontSize:11)))))
 ]);
 Widget _list(String title,String subtitle,List<Widget> children)=>ListView(padding:const EdgeInsets.all(14),children:[Text(title,style:const TextStyle(fontSize:20,fontWeight:FontWeight.w900)),const SizedBox(height:4),Text(subtitle,style:const TextStyle(color:muted,fontSize:12)),const SizedBox(height:14),...children]);
 Widget _hero(String a,String b)=>Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(borderRadius:BorderRadius.circular(18),gradient:const LinearGradient(colors:[Color(0xFF29483B),Color(0xFF17251F)])),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(a,style:const TextStyle(color:gold,fontWeight:FontWeight.bold,letterSpacing:1.3)),const SizedBox(height:5),Text(b,style:const TextStyle(fontSize:19,fontWeight:FontWeight.bold))]));
 Widget _gridStat(String a,String b,IconData i)=>Card(color:panel,child:ListTile(leading:Icon(i,color:gold),title:Text(b,style:const TextStyle(fontWeight:FontWeight.bold)),subtitle:Text(a,style:const TextStyle(color:muted,fontSize:11))));
 Widget _section(String s)=>Padding(padding:const EdgeInsets.fromLTRB(3,16,3,5),child:Text(s,style:const TextStyle(color:gold,fontWeight:FontWeight.bold,letterSpacing:1.2,fontSize:11)));
 Widget _card(String a,String b,IconData i,{VoidCallback? onTap})=>Card(color:panel,child:ListTile(onTap:onTap,leading:Icon(i,color:gold),title:Text(a),subtitle:Text(b,style:const TextStyle(color:muted,fontSize:11)),trailing:onTap==null?null:const Icon(Icons.chevron_right)));
 Widget _meter(String s,int v)=>Padding(padding:const EdgeInsets.only(bottom:5),child:Row(children:[SizedBox(width:88,child:Text(s,style:const TextStyle(color:muted,fontSize:10))),Expanded(child:LinearProgressIndicator(value:v/100,minHeight:5,backgroundColor:Colors.white10,color:gold)),const SizedBox(width:8),Text('$v',style:const TextStyle(fontSize:10))]));
 IconData _newsIcon(NewsCategory c)=>switch(c){NewsCategory.politics=>Icons.account_balance,NewsCategory.diplomacy=>Icons.handshake,NewsCategory.family=>Icons.family_restroom,NewsCategory.war=>Icons.shield,NewsCategory.economy=>Icons.store,NewsCategory.intrigue=>Icons.visibility};
}

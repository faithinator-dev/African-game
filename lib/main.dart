import 'package:flutter/material.dart';

import 'features/world_map/world_map_home_screen.dart';
import 'features/character/character_creation_screen.dart';
import 'ui/app_theme.dart';

void main() => runApp(const AfricanEmpiresApp());

class AfricanEmpiresApp extends StatelessWidget {
  const AfricanEmpiresApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'African Empires — A Living Historical World',
        theme: buildEmpireTheme(),
        home: WorldMapHomeScreen(onStartCharacter:(context,polity,title){
          Navigator.of(context).push(MaterialPageRoute(builder:(_)=>CharacterCreationScreen(
            startingPolity:polity,
            startingRulerTitle:title,
            onStartGame:(gameContext,name,role,startingPolity,startingTitle,background,ambition){
              Navigator.of(gameContext).pushAndRemoveUntil(
                MaterialPageRoute(builder:(_)=>WorldMapHomeScreen(
                  playerName:name,startingPolity:startingPolity,playerRole:role,startingRulerTitle:startingTitle,playerBackground:background,playerAmbition:ambition,
                )),
                (route)=>false,
              );
            },
          )));
        }),
      );
}

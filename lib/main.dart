import 'package:flutter/material.dart';

import 'features/campaign/campaign_selection_screen.dart';
import 'ui/app_theme.dart';

void main() => runApp(const AfricanEmpiresApp());

class AfricanEmpiresApp extends StatelessWidget {
  const AfricanEmpiresApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'African Empires — A Living Historical World',
        theme: buildEmpireTheme(),
        home: const CampaignSelectionScreen(),
      );
}

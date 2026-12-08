import 'package:flutter/material.dart';

import 'features/menu/main_menu_screen.dart';
import 'ui/app_theme.dart';

void main() => runApp(const PresidentRepublicApp());

class PresidentRepublicApp extends StatelessWidget {
  const PresidentRepublicApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'PRESIDENT — The Republic',
    theme: buildEmpireTheme(),
    home: const MainMenuScreen(),
  );
}

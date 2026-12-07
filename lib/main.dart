import 'package:flutter/material.dart';
import 'features/menu/main_menu_screen.dart';
import 'ui/app_theme.dart';

void main() => runApp(const AfricanEmpiresApp());

class AfricanEmpiresApp extends StatelessWidget {
  const AfricanEmpiresApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'African Empires — The Living World',
    theme: buildEmpireTheme(),
    home: const MainMenuScreen(),
  );
}

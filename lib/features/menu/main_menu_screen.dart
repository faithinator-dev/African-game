import 'package:flutter/material.dart';
import '../../ui/app_theme.dart';
import '../campaign/campaign_selection_screen.dart';
import '../world_map/africa_atlas_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        const DecoratedBox(
            decoration: BoxDecoration(
                gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF263A31), EmpireColors.ink, Color(0xFF090D0C)],
          stops: [0, .55, 1],
        ))),
        const CustomPaint(painter: _HorizonPainter()),
        SafeArea(
            child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(25, 24, 25, 28),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                            minHeight: constraints.maxHeight - 52),
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [
                                Container(
                                    width: 42,
                                    height: 42,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            color: EmpireColors.goldMuted),
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.black
                                            .withValues(alpha: .18)),
                                    child: const Icon(Icons.account_balance,
                                        color: EmpireColors.gold)),
                                const SizedBox(width: 12),
                                const Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text('A LIVING HISTORICAL WORLD',
                                          style: TextStyle(
                                              color: EmpireColors.gold,
                                              fontSize: 9,
                                              letterSpacing: 2,
                                              fontWeight: FontWeight.w700)),
                                      SizedBox(height: 4),
                                      Text('AFRICAN EMPIRES',
                                          style: TextStyle(
                                              color: EmpireColors.ivory,
                                              fontSize: 15,
                                              letterSpacing: 2.4,
                                              fontWeight: FontWeight.w800)),
                                    ]),
                              ]),
                              const SizedBox(height: 76),
                              const Text(
                                  'THE CONTINENT\nIS YOURS TO\nDISCOVER.',
                                  style: TextStyle(
                                      fontSize: 39,
                                      height: 1.04,
                                      letterSpacing: -1.2,
                                      fontWeight: FontWeight.w800,
                                      color: EmpireColors.ivory)),
                              const SizedBox(height: 17),
                              Container(
                                  width: 54,
                                  height: 2,
                                  color: EmpireColors.gold),
                              const SizedBox(height: 16),
                              const Text(
                                  'Many peoples. Many histories. A world that moves with or without you.',
                                  style: TextStyle(
                                      color: EmpireColors.muted,
                                      fontSize: 15,
                                      height: 1.55)),
                              const SizedBox(height: 32),
                              _MenuButton(
                                  title: 'BEGIN A NEW WORLD',
                                  subtitle:
                                      'Choose a campaign and shape your story',
                                  icon: Icons.explore_outlined,
                                  onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const CampaignSelectionScreen()))),
                              const SizedBox(height: 12),
                              _MenuButton(
                                  title: 'EXPLORE THE HISTORICAL ATLAS',
                                  subtitle:
                                      'Browse African polities, rulers and settlements in 1500 AD',
                                  icon: Icons.public,
                                  onTap: () => Navigator.of(context).push(
                                      MaterialPageRoute(
                                          builder: (_) => const Scaffold(
                                                backgroundColor: EmpireColors.ink,
                                                body: SafeArea(
                                                  child: AfricaAtlasScreen(),
                                                ),
                                              )))),
                              const SizedBox(height: 12),
                              const _MenuButton(
                                  title: 'CONTINUE',
                                  subtitle: 'Campaign saves will appear here',
                                  icon: Icons.bookmark_outline,
                                  enabled: false),
                              const SizedBox(height: 12),
                              const _MenuButton(
                                  title: 'CHRONICLE & DISCOVERY',
                                  subtitle:
                                      'Explore the histories represented in the game',
                                  icon: Icons.menu_book_outlined,
                                  enabled: false),
                              const SizedBox(height: 28),
                              const SizedBox(height: 32),
                              const Row(children: [
                                Icon(Icons.public,
                                    color: EmpireColors.goldMuted, size: 15),
                                SizedBox(width: 8),
                                Text('ANDROID EDITION  ·  EARLY DEVELOPMENT',
                                    style: TextStyle(
                                        color: EmpireColors.goldMuted,
                                        fontSize: 9,
                                        letterSpacing: 1.3,
                                        fontWeight: FontWeight.w700)),
                              ]),
                            ]),
                      ),
                    ))),
      ]),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton(
      {required this.title,
      required this.subtitle,
      required this.icon,
      this.onTap,
      this.enabled = true});
  final String title, subtitle;
  final IconData icon;
  final VoidCallback? onTap;
  final bool enabled;
  @override
  Widget build(BuildContext context) => Opacity(
      opacity: enabled ? 1 : .48,
      child: Material(
        color: const Color(0xCC171D18),
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                    color: enabled ? EmpireColors.goldMuted : EmpireColors.line,
                    width: .65)),
            child: Row(children: [
              Icon(icon, color: EmpireColors.gold, size: 23),
              const SizedBox(width: 14),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                    Text(title,
                        style: const TextStyle(
                            color: EmpireColors.ivory,
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                            letterSpacing: 1.1)),
                    const SizedBox(height: 4),
                    Text(subtitle,
                        style: const TextStyle(
                            color: EmpireColors.muted, fontSize: 11)),
                  ])),
              const Icon(Icons.chevron_right, color: EmpireColors.goldMuted),
            ]),
          ),
        ),
      ));
}

class _HorizonPainter extends CustomPainter {
  const _HorizonPainter();
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
        Offset(size.width * .72, size.height * .43),
        size.width * .29,
        Paint()..color = const Color(0xFFD9B66F).withValues(alpha: .10));
    final ridge = Paint()..color = const Color(0xFF35483B);
    final path = Path()
      ..moveTo(0, size.height * .59)
      ..quadraticBezierTo(size.width * .28, size.height * .43, size.width * .51,
          size.height * .59)
      ..quadraticBezierTo(
          size.width * .78, size.height * .73, size.width, size.height * .52)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(path, ridge);
    final frontPaint = Paint()..color = const Color(0xFF17251F);
    final front = Path()
      ..moveTo(0, size.height * .73)
      ..quadraticBezierTo(size.width * .3, size.height * .61, size.width * .58,
          size.height * .75)
      ..quadraticBezierTo(
          size.width * .82, size.height * .86, size.width, size.height * .69)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(front, frontPaint);
    final line = Paint()
      ..color = EmpireColors.gold.withValues(alpha: .20)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    for (var i = 0; i < 5; i++) {
      final y = size.height * (.78 + i * .035);
      canvas.drawLine(
          Offset(size.width * .08, y), Offset(size.width * .92, y), line);
    }
  }

  @override
  bool shouldRepaint(covariant _HorizonPainter oldDelegate) => false;
}

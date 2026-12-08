import 'package:material_ui/material_ui.dart';

import '../../simulation/domain/presidential_state.dart';
import '../../ui/app_theme.dart';
import 'presidential_office_screen.dart';

class NewPresidencyScreen extends StatefulWidget {
  const NewPresidencyScreen({super.key});

  @override
  State<NewPresidencyScreen> createState() => _NewPresidencyScreenState();
}

class _NewPresidencyScreenState extends State<NewPresidencyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _countryController = TextEditingController(text: 'Republic of Amani');
  final _presidentController = TextEditingController();
  final _capitalController = TextEditingController(text: 'Amani City');
  final _currencyController = TextEditingController(text: 'Amani Credit');

  @override
  void dispose() {
    _countryController.dispose();
    _presidentController.dispose();
    _capitalController.dispose();
    _currencyController.dispose();
    super.dispose();
  }

  void _beginPresidency() {
    if (!_formKey.currentState!.validate()) return;
    final state = PresidentialState.newRepublic(
      countryName: _countryController.text.trim(),
      presidentName: _presidentController.text.trim(),
      capitalName: _capitalController.text.trim(),
      currencyName: _currencyController.text.trim(),
    );
    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => PresidentialOfficeScreen(initialState: state),
    ));
  }

  String? _required(String? value, String label) {
    if (value == null || value.trim().isEmpty) return 'Enter a $label';
    if (value.trim().length < 2) return '$label must be at least 2 characters';
    return null;
  }

  InputDecoration _decoration(String label, String hint, IconData icon) => InputDecoration(
    labelText: label,
    hintText: hint,
    prefixIcon: Icon(icon, color: EmpireColors.goldMuted),
    filled: true,
    fillColor: EmpireColors.panel,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: EmpireColors.line)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: EmpireColors.line)),
    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: EmpireColors.gold)),
    errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: const BorderSide(color: Colors.redAccent)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NEW PRESIDENCY', style: TextStyle(fontSize: 12, letterSpacing: 1.5, fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
            children: [
              Container(
                height: 150,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF30483A), Color(0xFF151F1B), Color(0xFF101411)],
                  ),
                  border: Border.all(color: EmpireColors.goldMuted.withValues(alpha: .45)),
                ),
                padding: const EdgeInsets.all(18),
                child: const Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.end, children: [
                  Icon(Icons.account_balance, color: EmpireColors.gold, size: 28),
                  Spacer(),
                  Text('A NEW CHAPTER BEGINS', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.w800)),
                  SizedBox(height: 5),
                  Text('Establish your republic.', style: TextStyle(color: EmpireColors.ivory, fontSize: 23, fontWeight: FontWeight.w800)),
                ]),
              ),
              const SizedBox(height: 23),
              const Text('YOUR COUNTRY', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 1.6, fontWeight: FontWeight.w800)),
              const SizedBox(height: 7),
              const Text('Give your fictional nation its identity. You can expand its flag, constitution and regional identities in later updates.', style: TextStyle(color: EmpireColors.muted, fontSize: 12, height: 1.5)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _countryController,
                textCapitalization: TextCapitalization.words,
                maxLength: 36,
                validator: (value) => _required(value, 'country name'),
                decoration: _decoration('Country name', 'Republic of Amani', Icons.flag_outlined).copyWith(counterStyle: const TextStyle(color: EmpireColors.goldMuted)),
              ),
              const SizedBox(height: 13),
              TextFormField(
                controller: _capitalController,
                textCapitalization: TextCapitalization.words,
                maxLength: 28,
                validator: (value) => _required(value, 'capital name'),
                decoration: _decoration('Capital city', 'Amani City', Icons.location_city).copyWith(counterStyle: const TextStyle(color: EmpireColors.goldMuted)),
              ),
              const SizedBox(height: 13),
              TextFormField(
                controller: _currencyController,
                textCapitalization: TextCapitalization.words,
                maxLength: 24,
                validator: (value) => _required(value, 'currency name'),
                decoration: _decoration('National currency', 'Amani Credit', Icons.payments_outlined).copyWith(counterStyle: const TextStyle(color: EmpireColors.goldMuted)),
              ),
              const SizedBox(height: 24),
              const Text('YOUR PRESIDENCY', style: TextStyle(color: EmpireColors.gold, fontSize: 10, letterSpacing: 1.6, fontWeight: FontWeight.w800)),
              const SizedBox(height: 7),
              const Text('You begin as the sitting President, with a cabinet already appointed and a four-year constitutional term ahead.', style: TextStyle(color: EmpireColors.muted, fontSize: 12, height: 1.5)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _presidentController,
                textCapitalization: TextCapitalization.words,
                maxLength: 30,
                validator: (value) => _required(value, 'President name'),
                decoration: _decoration('President name', 'Enter your leader name', Icons.person_outline).copyWith(counterStyle: const TextStyle(color: EmpireColors.goldMuted)),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: EmpireColors.panel, borderRadius: BorderRadius.circular(14), border: Border.all(color: EmpireColors.line)),
                child: const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.schedule, color: EmpireColors.gold, size: 19),
                  SizedBox(width: 11),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('REAL-TIME GOVERNANCE', style: TextStyle(color: EmpireColors.ivory, fontSize: 11, fontWeight: FontWeight.w800)),
                    SizedBox(height: 4),
                    Text('Simulation begins at 08:00 on Day 1. Pause or change speed whenever you need.', style: TextStyle(color: EmpireColors.muted, fontSize: 11, height: 1.45)),
                  ])),
                ]),
              ),
              const SizedBox(height: 22),
              FilledButton.icon(
                onPressed: _beginPresidency,
                icon: const Icon(Icons.arrow_forward),
                label: const Text('ESTABLISH MY PRESIDENCY'),
              ),
              const SizedBox(height: 10),
              Center(child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('BACK TO MAIN MENU', style: TextStyle(color: EmpireColors.muted, fontSize: 11, letterSpacing: 1)),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

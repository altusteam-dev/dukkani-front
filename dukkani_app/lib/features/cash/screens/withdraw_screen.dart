import 'package:material_ui/material_ui.dart';

import '../widgets/money_form.dart';

/// سحب أموال (09.10).
class WithdrawScreen extends StatelessWidget {
  const WithdrawScreen({super.key});

  @override
  Widget build(BuildContext context) => const MoneyForm(deposit: false);
}

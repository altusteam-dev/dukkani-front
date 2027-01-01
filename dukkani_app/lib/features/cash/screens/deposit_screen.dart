import 'package:material_ui/material_ui.dart';

import '../widgets/money_form.dart';

/// إيداع أموال (09.09).
class DepositScreen extends StatelessWidget {
  const DepositScreen({super.key});

  @override
  Widget build(BuildContext context) => const MoneyForm(deposit: true);
}

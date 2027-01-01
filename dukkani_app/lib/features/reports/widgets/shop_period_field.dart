import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// The period of reports and logs. Tapping it picks another one for all.
class ShopPeriodField extends StatelessWidget {
  const ShopPeriodField({super.key});

  @override
  Widget build(BuildContext context) =>
      PeriodField(context.shop.period.label, to: '/reports/period');
}

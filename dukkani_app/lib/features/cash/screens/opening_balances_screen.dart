import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// الأرصدة الافتتاحية (09.13).
class OpeningBalancesScreen extends StatefulWidget {
  const OpeningBalancesScreen({super.key});

  @override
  State<OpeningBalancesScreen> createState() => _OpeningBalancesScreenState();
}

class _OpeningBalancesScreenState extends State<OpeningBalancesScreen>
    with Inputs {
  static const _labels = ['نقد الليرة', 'نقد الدولار', 'رصيد شام كاش بالليرة'];

  /// The first day with a movement.
  late final DateTime _opened = shop.cashMoves.value.fold(
    now(),
    (first, move) => move.time.isBefore(first) ? move.time : first,
  );

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الأرصدة الافتتاحية',
    action: AppButton(
      'حفظ الأرصدة',
      onTap: () {
        shop.opening.value = [for (final label in _labels) number(label)];
        showNote(context, 'حُفظت الأرصدة');
        context.go('/cash');
      },
    ),
    children: [
      for (final (i, label) in _labels.indexed) ...[
        AppField(
          label: label,
          controller: input(label, shop.opening.value[i]),
          number: true,
        ),
        const Gap(12),
      ],
      AppField.picker(
        label: 'تاريخ الافتتاح',
        controller: input('date', _opened.numeric),
        isDate: true,
      ),
      const Gap(12),
      const InfoNote(
        'تسجل الأرصدة الافتتاحية بصورة مستقلة عن إيرادات البيع.',
        tone: Tone.caution,
        minHeight: 64,
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/return_item_card.dart';

/// حالة المنتج المرتجع (06.20). Closes with the chosen [ReturnCondition].
class ReturnConditionScreen extends StatefulWidget {
  const ReturnConditionScreen({super.key});

  @override
  State<ReturnConditionScreen> createState() => _ReturnConditionScreenState();
}

class _ReturnConditionScreenState extends State<ReturnConditionScreen> {
  static const _labels = ['سليم', 'تالف قبل البيع', 'تلف بسبب الزبون'];

  late int _selected = switch (ModalRoute.of(context)?.settings.arguments) {
    ReturnCondition.usable => 0,
    _ => 1,
  };

  /// Damage by the customer is refused, so it cannot be kept.
  bool get _refused => _selected == 2;

  Widget _option(int index) => ChoiceOption(
    _labels[index],
    selected: index == _selected,
    height: index == 2 ? 48 : 44,
    onTap: () => setState(() => _selected = index),
  );

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'حالة المنتج المرتجع',
    action: AppButton(
      'العودة إلى البنود',
      enabled: !_refused,
      onTap: () =>
          Navigator.of(context).pop<Object?>(ReturnCondition.values[_selected]),
    ),
    children: [
      const FieldLabel('حالة المنتج', line: 28),
      const Gap(6),
      Halves(_option(0), _option(1), gap: 8),
      const Gap(12),
      _option(2),
      const Gap(12),
      InfoNote(
        'يرفض المنتج الذي أتلفه الزبون. التالف قبل البيع يسجل خسارة للمحل دون إعادته للمخزون المتاح.',
        tone: _refused ? Tone.critical : Tone.caution,
        minHeight: 87,
      ),
    ],
  );
}

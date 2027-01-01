import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// Barcode box with the button that fills it: from the camera, or with a new
/// code made for the shop.
class BarcodeField extends StatelessWidget {
  const BarcodeField({
    super.key,
    required this.label,
    required this.buttonLabel,
    required this.controller,
  });

  final String label;
  final String buttonLabel;
  final TextEditingController controller;

  static const _scan = 'مسح الباركود';
  static const _generate = 'توليد باركود داخلي';

  Future<void> _fill(BuildContext context) async {
    final choice = await showChoices(
      context,
      title: 'الباركود',
      options: const [_scan, _generate],
    );
    if (choice == null || !context.mounted) return;
    if (choice == _scan) {
      final found = await Navigator.of(context)
          .pushNamed<Object?>('/sale/find-barcode', arguments: newBarcode);
      if (found is String) controller.text = found;
      return;
    }
    // Codes that start with 2 are kept for use inside shops.
    final digits = [2, for (var i = 0; i < 11; i++) Random().nextInt(10)];
    var sum = 0;
    for (final (i, digit) in digits.indexed) {
      sum += i.isEven ? digit : digit * 3;
    }
    controller.text = [...digits, (10 - sum % 10) % 10].join();
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      AppField(label: label, controller: controller, hint: 'أدخل القيمة'),
      const Gap(12),
      AppButton.card(buttonLabel, onTap: () => _fill(context)),
    ],
  );
}

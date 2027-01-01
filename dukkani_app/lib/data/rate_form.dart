import 'package:material_ui/material_ui.dart';

import '../core/widgets/kit.dart';
import 'shop.dart';

/// Picking the exchange rate: by itself or by hand.
mixin RateForm<T extends StatefulWidget> on Inputs<T> {
  /// Whether the form opens on the rate by hand.
  bool get opensManual;

  late bool manual = opensManual || shop.rate.value.manual;
  bool updating = false;

  @override
  void initState() {
    super.initState();
    input('rate', rateText(shop.rate.value.value));
  }

  String get updated {
    final rate = shop.rate.value;
    return daysAgo(rate.updatedAt) == 0
        ? rate.updatedAt.clock24
        : rate.updatedAt.named;
  }

  bool get canSave => !manual || number('rate') > 0;

  /// Stands in for asking the rate service.
  Future<void> updateNow() async {
    if (updating) return;
    setState(() => updating = true);
    await Future<void>.delayed(const Duration(milliseconds: 1100));
    shop.updateRate();
    if (!mounted) return;
    input('rate').text = rateText(shop.rate.value.value);
    setState(() => updating = false);
    showNote(context, 'حُدّث سعر الصرف');
  }

  void saveRate() {
    if (manual) {
      shop.rate.value = Rate(number('rate'), now(), manual: true);
    } else if (shop.rate.value.manual) {
      shop.updateRate();
    }
  }
}

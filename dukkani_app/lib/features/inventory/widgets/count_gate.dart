import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/count_settings.dart';

/// Shows [child] while its count is switched on in the settings, and says that
/// it is off otherwise.
class CountGate extends StatelessWidget {
  const CountGate.cash({super.key, required this.child})
    : title = 'جرد الصندوق',
      _isCash = true;

  const CountGate.products({super.key, required this.child})
    : title = 'جرد المنتجات',
      _isCash = false;

  final String title;
  final Widget child;
  final bool _isCash;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: countSettings,
    builder: (context, settings, _) =>
        (_isCash ? settings.cash : settings.products)
        ? child
        : AppPage(
            title: title,
            action: const CountSettingsButton(),
            children: [const Gap(72), CountOffMessage('$title غير مفعّل')],
          ),
  );
}

class CountOffMessage extends StatelessWidget {
  const CountOffMessage(this.title, {super.key});

  final String title;

  @override
  Widget build(BuildContext context) => StateMessage(
    icon: AppIcons.inventory,
    title: title,
    message: 'فعّله من إعدادات الدوام والجرد لتبدأ جلسة جديدة.',
  );
}

class CountSettingsButton extends StatelessWidget {
  const CountSettingsButton({super.key});

  @override
  Widget build(BuildContext context) =>
      const AppButton('فتح إعدادات الجرد', to: '/settings/work-day');
}

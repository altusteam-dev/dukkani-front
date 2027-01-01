import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تعذر تحديث سعر الصرف (90.26).
class RateUpdateFailedScreen extends StatelessWidget {
  const RateUpdateFailedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('متابعة', onTap: context.back),
        const Gap(6),
        AppButton.card(
          'إدخال سعر يدوي',
          height: 52,
          to: '/settings/manual-rate',
        ),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.warning,
        title: 'تعذر تحديث سعر الصرف',
        message: 'استخدم آخر سعر صالح عند الحاجة للتحويل أو أدخل سعراً يدوياً.',
        tone: Tone.caution,
      ),
    ],
  );
}

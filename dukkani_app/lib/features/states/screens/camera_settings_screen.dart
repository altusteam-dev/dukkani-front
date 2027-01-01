import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// فعّل الكاميرا من الإعدادات (90.37).
class CameraSettingsScreen extends StatelessWidget {
  const CameraSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'مسح الباركود',
    titleSize: 26,
    gap: 95,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton(
          'فتح إعدادات الهاتف',
          onTap: () => showLater(context, 'إعدادات الهاتف'),
        ),
        const Gap(6),
        AppButton.card('الإدخال اليدوي', height: 52, to: '/sale/enter-barcode'),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.camera,
        title: 'فعّل الكاميرا من الإعدادات',
        message: 'إذن الكاميرا معطل. يمكنك السماح به من إعدادات الهاتف.',
        tone: Tone.caution,
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// السماح باستخدام الكاميرا (90.35).
class CameraPermissionScreen extends StatelessWidget {
  const CameraPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'مسح الباركود',
    titleSize: 26,
    gap: 95,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('السماح باستخدام الكاميرا', to: '/sale/scan'),
        const Gap(6),
        AppButton.card(
          'إدخال الباركود يدوياً',
          height: 52,
          to: '/sale/enter-barcode',
        ),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.camera,
        title: 'السماح باستخدام الكاميرا',
        message:
            'يحتاج دكاني إلى الكاميرا لقراءة الباركود. الإدخال اليدوي متاح.',
      ),
    ],
  );
}

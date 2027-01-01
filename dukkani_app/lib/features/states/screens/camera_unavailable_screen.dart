import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// الكاميرا غير متاحة (90.36).
class CameraUnavailableScreen extends StatelessWidget {
  const CameraUnavailableScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'مسح الباركود',
    titleSize: 26,
    gap: 95,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('إعادة طلب الإذن', to: '/states/camera-permission'),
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
        title: 'الكاميرا غير متاحة',
        message: 'لم يتم منح الإذن. أعد الطلب أو تابع الإدخال اليدوي.',
        tone: Tone.caution,
      ),
    ],
  );
}

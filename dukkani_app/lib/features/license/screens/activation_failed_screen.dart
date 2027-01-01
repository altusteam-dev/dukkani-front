import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تعذر التفعيل (10.14).
class ActivationFailedScreen extends StatelessWidget {
  const ActivationFailedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعذر التفعيل',
    action: AppButton('اختيار ملف آخر', to: '/license/request'),
    children: [
      SummaryCard(
        const SummaryData(
          'التحقق من الترخيص',
          'ملف غير صالح',
          'الترخيص غير مطابق لهذا الجهاز',
        ),
        icon: AppIcons.settings,
        tone: Tone.critical,
      ),
      const Gap(12),
      InfoNote(
        'تواصل مع فريق دكاني للحصول على ملف ترخيص صحيح. لم تتأثر بيانات المحل.',
        minHeight: 86,
      ),
      const Gap(12),
      AppButton.card('عرض رمز طلب التفعيل', to: '/license/request'),
    ],
  );
}

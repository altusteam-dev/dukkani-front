import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// الدعم والمساعدة (10.18).
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الدعم والمساعدة',
    children: [
      RowList([
        const RowData('التفعيل والترخيص', to: '/license'),
        const RowData('النسخ الاحتياطي والاستعادة', to: '/backup'),
        const RowData('تحديث التطبيق', to: '/settings/update'),
        RowData(
          'المشكلات الفنية',
          onTap: () => showLater(context, 'التواصل مع الدعم'),
        ),
      ]),
      const Gap(8),
      InfoNote(
        'عند الإبلاغ عن مشكلة، أرفق إصدار التطبيق ووصف المشكلة. لا تشارك بيانات المحل المالية دون حاجة.',
        minHeight: 86,
      ),
      const Gap(12),
      AppButton.card(
        'التواصل مع فريق الدعم',
        onTap: () => showLater(context, 'التواصل مع الدعم'),
      ),
    ],
  );
}

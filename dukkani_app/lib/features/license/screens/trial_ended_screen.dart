import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// انتهت الفترة التجريبية (10.13).
class TrialEndedScreen extends StatelessWidget {
  const TrialEndedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'انتهت الفترة التجريبية',
    titleSize: 23,
    action: AppButton('تفعيل التطبيق', to: '/license/request'),
    children: [
      SummaryCard(
        const SummaryData(
          'حالة التطبيق',
          'للقراءة فقط',
          'انتهت تجربة الأيام السبعة',
        ),
        icon: AppIcons.settings,
      ),
      const Gap(12),
      InfoNote(
        'بياناتك محفوظة. يمكنك عرض الفواتير والتقارير والتصدير والنسخ الاحتياطي.',
        minHeight: 86,
      ),
      const Gap(12),
      InfoNote(
        'يتطلب إنشاء العمليات التجارية أو تعديلها تفعيل الترخيص.',
        minHeight: 64,
      ),
      const Gap(12),
      RowList([
        RowData('النسخ الاحتياطي', to: '/backup'),
        RowData('عرض التقارير', to: '/reports'),
      ]),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// انتهت الفترة التجريبية (90.38).
class TrialEndedNoticeSheet extends StatelessWidget {
  const TrialEndedNoticeSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 398,
    title: 'انتهت الفترة التجريبية',
    icon: AppIcons.lock,
    message: 'يمكن قراءة البيانات والتقارير والتصدير والنسخ الاحتياطي. فعّل الترخيص لإجراء العمليات الجديدة.',
    children: [
      AppButton('تفعيل دكاني', height: 50, to: '/license/request'),
      const Gap(10),
      AppButton.card('متابعة القراءة', height: 50, to: '/'),
    ],
  );
}

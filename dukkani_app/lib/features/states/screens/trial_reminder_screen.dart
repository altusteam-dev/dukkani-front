import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../demo/trial_reminder_demo.dart';

/// الترخيص والتفعيل (90.39).
class TrialReminderScreen extends StatelessWidget {
  const TrialReminderScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الترخيص والتفعيل',
    titleSize: 26,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('تفعيل التطبيق', to: '/license/request'),
        const Gap(6),
        AppButton.card('متابعة التجربة', height: 52, to: '/'),
      ],
    ),
    children: [
      SummaryCard(TrialReminderDemo.summary),
      const Gap(12),
      InfoNote(
        'جميع الوظائف متاحة خلال التجربة. الترخيص دائم بشراء لمرة واحدة.',
        minHeight: 72,
      ),
    ],
  );
}

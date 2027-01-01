import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// جاري الاستعادة (90.14). Opens with the [Backup] to put back.
class SetupRestoringScreen extends StatelessWidget {
  const SetupRestoringScreen({super.key});

  void _finish(BuildContext context) {
    final backup = ModalRoute.of(context)?.settings.arguments;
    if (backup is Backup) shop.restore(backup.memory);
    context.finish('/setup/welcome-back', leaving: '/setup');
  }

  @override
  Widget build(BuildContext context) => ProgressRun(
    onDone: () => _finish(context),
    builder: (context, value) => AppPage(
      gap: 77,
      children: [
        const StateMessage(
          icon: AppIcons.refresh,
          title: 'جاري استعادة البيانات',
          message: 'لا تغلق التطبيق حتى اكتمال الاستعادة.',
        ),
        const Gap(29),
        ProgressLine(value),
        const Gap(30),
        RowList(
          progressSteps(const [
            'التحقق',
            'حفظ الحالة السابقة',
            'استعادة البيانات',
            'التحقق النهائي',
          ], value),
          height: 58,
          compact: true,
        ),
      ],
    ),
  );
}

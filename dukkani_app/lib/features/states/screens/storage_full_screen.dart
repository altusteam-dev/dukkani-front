import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// مساحة التخزين غير كافية (90.25).
class StorageFullScreen extends StatelessWidget {
  const StorageFullScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppButton('إعادة المحاولة', onTap: context.back),
        const Gap(6),
        AppButton.card('رجوع', height: 52, onTap: context.back),
      ],
    ),
    children: [
      StateMessage(
        icon: AppIcons.warning,
        title: 'مساحة التخزين غير كافية',
        message: 'حرر مساحة على الجهاز ثم أعد المحاولة.',
        tone: Tone.caution,
      ),
    ],
  );
}

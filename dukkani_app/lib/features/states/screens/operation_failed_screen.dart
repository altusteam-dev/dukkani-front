import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تعذر إكمال العملية (90.24).
class OperationFailedScreen extends StatelessWidget {
  const OperationFailedScreen({super.key});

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
        title: 'تعذر إكمال العملية',
        message: 'لم تعتمد التغييرات. يمكنك العودة أو إعادة المحاولة.',
        tone: Tone.critical,
      ),
    ],
  );
}

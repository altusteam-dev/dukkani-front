import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تغييرات غير محفوظة (90.29).
class UnsavedChangesSheet extends StatelessWidget {
  const UnsavedChangesSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 458,
    title: 'تغييرات غير محفوظة',
    icon: AppIcons.save,
    message: 'تابع التعديل أو احفظ المسودة إن كانت العملية تدعم ذلك.',
    tone: Tone.critical,
    children: [
      AppButton('متابعة التعديل', height: 50, onTap: context.back),
      const Gap(10),
      AppButton.card('حفظ المسودة', height: 50, onTap: context.back),
      const Gap(10),
      AppButton.danger('تجاهل التغييرات', height: 50, onTap: context.back),
    ],
  );
}

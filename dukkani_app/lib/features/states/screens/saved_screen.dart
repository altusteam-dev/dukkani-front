import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تم الحفظ بنجاح (90.28).
class SavedScreen extends StatelessWidget {
  const SavedScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: AppButton('تم', onTap: context.back),
    children: [
      StateMessage(
        icon: AppIcons.check,
        title: 'تم الحفظ بنجاح',
        message: 'تم اعتماد التغييرات وحفظها على جهازك.',
        tone: Tone.positive,
      ),
    ],
  );
}

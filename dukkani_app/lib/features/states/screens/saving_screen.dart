import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// جاري حفظ العملية (90.23).
class SavingScreen extends StatelessWidget {
  const SavingScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    children: [
      StateMessage(
        icon: AppIcons.refresh,
        title: 'جاري حفظ العملية',
        message: 'يتم حفظ البيانات محلياً. لا تكرر الاعتماد.',
      ),
    ],
  );
}

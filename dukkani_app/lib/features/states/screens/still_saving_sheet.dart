import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// العملية قيد الحفظ (90.30).
class StillSavingSheet extends StatelessWidget {
  const StillSavingSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    minHeight: 278,
    title: 'العملية قيد الحفظ',
    icon: AppIcons.refresh,
    message: 'لا تضغط على الاعتماد مرة أخرى. يرجى انتظار نتيجة العملية.',
    children: [],
  );
}

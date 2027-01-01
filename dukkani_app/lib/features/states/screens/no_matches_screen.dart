import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// لا توجد نتائج مطابقة (90.22).
class NoMatchesScreen extends StatelessWidget {
  const NoMatchesScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'نتائج التصفية',
    titleSize: 26,
    gap: 95,
    action: AppButton('إعادة ضبط الفلاتر', onTap: context.back),
    children: [
      StateMessage(
        icon: AppIcons.search,
        title: 'لا توجد نتائج مطابقة',
        message: 'غيّر الفترة أو الفلاتر المحددة.',
      ),
    ],
  );
}

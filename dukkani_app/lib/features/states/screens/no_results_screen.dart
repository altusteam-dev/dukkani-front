import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// لم نجد نتائج (90.21).
class NoResultsScreen extends StatelessWidget {
  const NoResultsScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'نتائج البحث',
    titleSize: 26,
    gap: 95,
    action: AppButton('إعادة البحث', onTap: context.back),
    children: [
      StateMessage(
        icon: AppIcons.search,
        title: 'لم نجد نتائج',
        message: 'جرّب اسماً مختلفاً أو تحقق من الباركود.',
      ),
    ],
  );
}

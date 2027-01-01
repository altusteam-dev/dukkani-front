import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// إضافة منتج (90.31).
class DisabledSaveScreen extends StatelessWidget {
  const DisabledSaveScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إضافة منتج',
    titleSize: 26,
    action: AppButton('حفظ المنتج', enabled: false),
    children: [],
  );
}

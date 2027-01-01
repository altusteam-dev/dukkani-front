import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// لا توجد فواتير بعد (90.19).
class NoInvoicesScreen extends StatelessWidget {
  const NoInvoicesScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الفواتير',
    titleSize: 26,
    gap: 95,
    children: [
      StateMessage(
        icon: AppIcons.file,
        title: 'لا توجد فواتير بعد',
        message: 'ستظهر الفواتير بعد اعتمادها.',
      ),
    ],
  );
}

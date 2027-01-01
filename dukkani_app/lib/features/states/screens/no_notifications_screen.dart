import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// لا توجد إشعارات (90.20).
class NoNotificationsScreen extends StatelessWidget {
  const NoNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'الإشعارات',
    titleSize: 26,
    gap: 95,
    children: [
      StateMessage(
        icon: AppIcons.bellLine,
        title: 'لا توجد إشعارات',
        message: 'ستظهر تنبيهات المحل المهمة هنا.',
      ),
    ],
  );
}

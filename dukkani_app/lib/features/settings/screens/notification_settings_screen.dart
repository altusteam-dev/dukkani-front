import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/settings_form.dart';

/// إعدادات الإشعارات (10.09).
class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen>
    with SettingsForm {
  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إعدادات الإشعارات',
    action: AppButton('حفظ الإعدادات', onTap: saveSettings),
    children: [
      toggle('notify.low', 'تنبيهات نواقص المخزون'),
      const Gap(8),
      toggle('notify.out', 'تنبيه المنتجات النافدة'),
      const Gap(8),
      toggle('notify.expiry', 'تنبيه قرب انتهاء الصلاحية'),
      const Gap(8),
      toggle('notify.backup', 'تنبيه فشل النسخ الاحتياطي'),
      const Gap(8),
      const InfoNote(
        'التنبيهات محلية ولا تتطلب اتصالاً دائماً بالإنترنت.',
        minHeight: 64,
      ),
    ],
  );
}

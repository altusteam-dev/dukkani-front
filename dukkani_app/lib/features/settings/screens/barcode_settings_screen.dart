import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/settings_form.dart';

/// إعدادات الباركود (10.03).
class BarcodeSettingsScreen extends StatefulWidget {
  const BarcodeSettingsScreen({super.key});

  @override
  State<BarcodeSettingsScreen> createState() => _BarcodeSettingsScreenState();
}

class _BarcodeSettingsScreenState extends State<BarcodeSettingsScreen>
    with SettingsForm {
  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إعدادات الباركود',
    action: AppButton('حفظ الإعدادات', onTap: saveSettings),
    children: [
      toggle('scan.continuous', 'المسح المتتابع'),
      const Gap(8),
      toggle('scan.sound', 'صوت نجاح المسح'),
      const Gap(8),
      toggle('scan.vibrate', 'الاهتزاز عند نجاح المسح'),
      const Gap(8),
      toggle('scan.unknownSound', 'صوت تنبيه الباركود المجهول'),
      const Gap(8),
      const InfoNote(
        'يمنع التطبيق تكرار القراءة غير المقصودة عند بقاء الباركود أمام الكاميرا.',
        minHeight: 86,
      ),
      const Gap(12),
      AppButton.card(
        'تجربة صوت المسح',
        onTap: () {
          SystemSound.play(SystemSoundType.click);
          showNote(context, 'صوت المسح');
        },
      ),
    ],
  );
}

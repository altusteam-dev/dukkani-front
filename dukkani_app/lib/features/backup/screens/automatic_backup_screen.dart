import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../../data/settings_form.dart';
import '../../../core/remembered.dart';

/// النسخ التلقائي (09.51).
class AutomaticBackupScreen extends StatefulWidget {
  const AutomaticBackupScreen({super.key});

  @override
  State<AutomaticBackupScreen> createState() => _AutomaticBackupScreenState();
}

class _AutomaticBackupScreenState extends State<AutomaticBackupScreen>
    with Inputs, SettingsForm {
  @override
  Widget build(BuildContext context) => AppPage(
    title: 'النسخ التلقائي',
    action: AppButton(
      'حفظ الإعدادات',
      onTap: () {
        change('backup.every', text('every'));
        if (has('time')) change('backup.time', text('time'));
        saveSettings();
      },
    ),
    children: [
      toggle('backup.auto', 'تفعيل النسخ التلقائي'),
      const Gap(8),
      AppField.picker(
        label: 'الدورية',
        options: FieldOptions.backupFrequencies,
        controller: input('every', recall('backup.every', 'يومياً')),
      ),
      const Gap(12),
      AppField(
        label: 'الوقت المفضل',
        controller: input('time', recall('backup.time', '03:00')),
      ),
      const Gap(12),
      ListRow(
        RowData(
          'النسخ التلقائية المحفوظة',
          value:
              '${shop.backups.value.where((b) => b.automatic && !b.failed).length}',
        ),
      ),
      const Gap(8),
      const InfoNote(
        'ينفذ النسخ التلقائي وفق قيود نظام Android، وقد يختلف وقت التنفيذ الفعلي.',
        minHeight: 86,
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// سجل النسخ الاحتياطية (09.50).
class BackupLogScreen extends StatelessWidget {
  const BackupLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final backups = context.shop.backups.value;
    return AppPage(
      title: 'سجل النسخ الاحتياطية',
      children: [
        ChoiceView(
          const ['الكل', 'تلقائي', 'يدوي'],
          columns: 3,
          builder: (index) => RowList([
            for (final backup in backups)
              if (index == 0 || backup.automatic == (index == 1))
                RowData(
                  backup.label,
                  subtitle: backup.failed
                      ? 'فشل النسخ'
                      : '${backup.kind} · ناجح',
                  value: backup.failed ? 'فشل' : backup.size,
                  tone: backup.failed ? Tone.critical : Tone.neutral,
                  onTap: () {
                    shop.open(backup);
                    context.go(
                      backup.failed ? '/backup/failed' : '/backup/details',
                    );
                  },
                ),
          ], height: 66),
        ),
        const Gap(8),
        InfoNote(
          'يحتفظ التطبيق بأحدث سبع نسخ تلقائية. لا تحذف النسخ اليدوية المصدرة تلقائياً.',
          minHeight: 86,
        ),
      ],
    );
  }
}

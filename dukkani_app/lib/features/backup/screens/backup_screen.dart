import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../core/remembered.dart';
import '../../../data/shop.dart';

/// النسخ الاحتياطي (09.48).
class BackupScreen extends StatelessWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final last = context.shop.lastBackup;
    return AppPage(
      title: 'النسخ الاحتياطي',
      action: AppButton('إنشاء نسخة الآن', to: '/backup/create'),
      children: [
        SummaryCard(
          last == null
              ? const SummaryData(
                  'آخر نسخة احتياطية',
                  'لا توجد',
                  'أنشئ نسخة الآن',
                )
              : SummaryData(
                  'آخر نسخة احتياطية',
                  '${last.time.relative} ${last.time.clock24}',
                  'نجاح · ${last.size}',
                ),
          icon: AppIcons.backup,
          tone: Tone.positive,
        ),
        const Gap(12),
        RowList([
          RowData(
            'تصدير نسخة',
            subtitle: 'حفظ الملف خارج التطبيق',
            onTap: () {
              if (last != null) shop.open(last);
              context.go('/backup/details');
            },
          ),
          RowData(
            'استعادة البيانات',
            subtitle: 'اختيار ملف نسخة احتياطية',
            to: '/backup/restore',
          ),
          RowData(
            'سجل النسخ',
            subtitle: 'النسخ اليدوية والتلقائية',
            to: '/backup/log',
          ),
          RowData(
            'النسخ التلقائي',
            subtitle: recall('backup.auto', true)
                ? recall('backup.every', 'يومياً')
                : 'متوقف',
            to: '/backup/automatic',
          ),
        ], height: 66),
        const Gap(8),
        InfoNote(
          'النسخة الموجودة داخل الهاتف لا تحمي البيانات عند فقدانه. احتفظ بنسخة خارج الجهاز.',
          tone: Tone.caution,
          minHeight: 86,
        ),
      ],
    );
  }
}

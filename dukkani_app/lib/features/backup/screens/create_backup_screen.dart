import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// إنشاء نسخة احتياطية (09.58).
class CreateBackupScreen extends StatelessWidget {
  const CreateBackupScreen({super.key});

  Future<void> _make(VoidCallback start, BuildContext context) async {
    start();
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    shop.makeBackup();
    if (context.mounted) {
      context.finish('/backup/done', leaving: '/backup/create');
    }
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'إنشاء نسخة احتياطية',
    action: BusyButton(
      'إنشاء النسخة',
      busy: 'جارٍ إنشاء النسخة…',
      onTap: (start) => _make(start, context),
    ),
    children: const [
      SectionTitle('محتويات النسخة', line: 34, bold: true),
      Gap(6),
      RowList([
        RowData('المنتجات والمخزون', value: 'مشمول'),
        RowData('الفواتير والمرتجعات', value: 'مشمول'),
        RowData('الديون والمصروفات', value: 'مشمول'),
        RowData('الأرصدة والجرد', value: 'مشمول'),
        RowData('الإعدادات والصور', value: 'مشمول'),
      ]),
      Gap(8),
      InfoNote(
        'ملف النسخة يحتوي بيانات مالية. مسؤولية حفظه ومشاركته بأمان تقع على المالك.',
        minHeight: 86,
      ),
      Gap(12),
      InfoNote('لا تشمل النسخة ترخيص الجهاز أو حالة التجربة.', minHeight: 64),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../import_license.dart';

/// نقل الترخيص (10.15).
class TransferLicenseScreen extends StatelessWidget {
  const TransferLicenseScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'نقل الترخيص',
    action: CopyButton(
      'نسخ رمز الطلب',
      text: transferCode,
      kind: AppButtonKind.primary,
      height: 52,
    ),
    children: [
      InfoNote(
        'عند تبديل الهاتف أو تعطله، يتولى فريق دكاني التحقق من الملكية وإصدار ترخيص بديل للمحل دون شراء جديد.',
        minHeight: 86,
      ),
      const Gap(12),
      AppField(label: 'رمز طلب الجهاز الجديد', value: transferCode),
      const Gap(12),
      RowList([RowData('إنشاء نسخة احتياطية', to: '/backup/create')]),
      const Gap(8),
      InfoNote(
        'تستعاد بيانات المحل على الجهاز البديل بصورة مستقلة عن ملف الترخيص.',
        minHeight: 86,
      ),
    ],
  );
}

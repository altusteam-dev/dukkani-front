import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../license/import_license.dart';

/// نقل الترخيص (90.12).
class SetupTransferLicenseScreen extends StatelessWidget {
  const SetupTransferLicenseScreen({super.key});

  Future<void> _import(BuildContext context, VoidCallback start) async {
    final valid = await importLicense(context, start);
    if (valid == null || !context.mounted) return;
    if (valid) return Navigator.of(context).pop<Object?>(true);
    showNote(context, 'الملف غير صالح لهذا الجهاز', tone: Tone.critical);
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'نقل الترخيص',
    titleSize: 26,
    action: BusyButton(
      'استيراد ملف الترخيص',
      busy: 'جارٍ التحقق من الملف…',
      onTap: (start) => _import(context, start),
    ),
    children: [
      InfoNote(
        'تواصل مع فريق دكاني للحصول على ترخيص بديل لهذا الجهاز.',
        minHeight: 72,
      ),
      const Gap(12),
      AppField(
        bordered: true,
        label: 'رمز طلب الجهاز',
        value: transferCode,
        height: 52,
      ),
      const Gap(12),
      CopyButton('نسخ رمز الطلب', text: transferCode),
      const Gap(12),
      InfoNote('لا تنقل النسخة الاحتياطية ترخيص الجهاز.', minHeight: 72),
    ],
  );
}

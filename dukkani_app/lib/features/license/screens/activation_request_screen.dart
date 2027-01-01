import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../import_license.dart';

/// طلب تفعيل دكاني (10.11)، وأثناء الإعداد (90.62).
class ActivationRequestScreen extends StatelessWidget {
  const ActivationRequestScreen({super.key, this.duringSetup = false});

  /// Opened from the welcome screen, before the shop exists.
  final bool duringSetup;

  Future<void> _import(BuildContext context, VoidCallback start) async {
    final valid = await importLicense(context, start);
    if (valid == null || !context.mounted) return;
    if (!valid && duringSetup) {
      return showNote(
        context,
        'الملف غير صالح لهذا الجهاز',
        tone: Tone.critical,
      );
    }
    if (!valid) return context.go('/license/failed');
    context.finish(
      duringSetup ? '/setup/activated' : '/license/done',
      leaving: duringSetup ? '/setup/activate' : '/license',
    );
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'طلب تفعيل دكاني',
    action: BusyButton(
      'استيراد ملف الترخيص',
      busy: 'جارٍ التحقق من الملف…',
      onTap: (start) => _import(context, start),
    ),
    children: [
      SummaryCard(
        const SummaryData(
          'تفعيل محلي',
          'رمز الطلب',
          'يرتبط الترخيص بهذا الجهاز',
        ),
        icon: AppIcons.settings,
      ),
      const Gap(12),
      AppField(label: 'رمز طلب التفعيل', value: requestCode),
      const Gap(12),
      CopyButton('نسخ رمز الطلب', text: requestCode),
      const Gap(12),
      AppButton.card(
        'مشاركة رمز الطلب',
        onTap: () => showLater(context, 'المشاركة'),
      ),
      const Gap(12),
      InfoNote(
        'أرسل رمز الطلب إلى فريق دكاني للحصول على ملف ترخيص موقع، ثم استورده من هاتفك.',
        minHeight: 86,
      ),
    ],
  );
}

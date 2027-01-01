import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../core/dates.dart';
import '../../../core/app_version.dart';

/// حول دكاني (10.17).
class AboutDukkaniScreen extends StatelessWidget {
  const AboutDukkaniScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'حول دكاني',
    children: [
      Text(
        'دكّـاني',
        textAlign: TextAlign.center,
        style: AppText.black(29, line: 43, color: context.colors.textPrimary),
      ),
      BodyText('الإصدار $appVersion', size: 11, line: 23, center: true),
      const Gap(30),
      SectionTitle('معلومات التطبيق', line: 34, bold: true),
      const Gap(6),
      RowList([
        const RowData('الإصدار', value: appVersion),
        const RowData('المنصة', value: 'Android'),
        const RowData('تخزين البيانات', value: 'محلي'),
        const RowData('الترخيص', value: 'شراء مرة واحدة'),
      ]),
      const Gap(8),
      InfoNote(
        'دكاني نظام إدارة مبيعات ومخزون مخصص لأصحاب المحلات الصغيرة.',
        minHeight: 64,
      ),
      const Gap(12),
      RowList([
        RowData(
          'حقوق التطوير',
          onTap: () => showNote(
            context,
            'دكاني © ${now().year} · جميع الحقوق محفوظة لفريق دكاني',
            tone: Tone.neutral,
          ),
        ),
        const RowData('الدعم والمساعدة', to: '/settings/support'),
      ]),
    ],
  );
}

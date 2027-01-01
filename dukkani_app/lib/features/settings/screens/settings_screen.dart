import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../core/theme/app_theme_mode.dart';

/// الإعدادات (10.01).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: appThemeMode,
    builder: (context, mode, _) => _page(mode),
  );

  Widget _page(ThemeMode mode) => AppPage(
    title: 'الإعدادات',
    children: [
      SectionTitle('البيع والمخزون', line: 34, bold: true),
      const Gap(6),
      RowList([
        RowData(
          'إعدادات البيع',
          subtitle: 'الخصم والأسعار والديون',
          to: '/settings/sale',
        ),
        RowData(
          'إعدادات الباركود',
          subtitle: 'المسح والصوت والاهتزاز',
          to: '/settings/barcode',
        ),
        RowData(
          'العملات وسعر الصرف',
          subtitle: 'القبض والتحديث',
          to: '/settings/currencies',
        ),
        RowData(
          'المخزون والصلاحية',
          subtitle: 'النواقص والدفعات',
          to: '/settings/stock',
        ),
        RowData(
          'الدوام والجرد',
          subtitle: 'دورة العمل وإعدادات الجرد',
          to: '/settings/work-day',
        ),
      ], height: 66),
      const Gap(8),
      SectionTitle('التطبيق', line: 34, bold: true),
      const Gap(6),
      RowList([
        RowData(
          'المظهر',
          subtitle: switch (mode) {
            ThemeMode.light => 'فاتح',
            ThemeMode.dark => 'داكن',
            ThemeMode.system => 'حسب النظام',
          },
          to: '/settings/appearance',
        ),
        RowData(
          'الإشعارات',
          subtitle: 'النواقص وفشل النسخ',
          to: '/settings/notifications',
        ),
        RowData('النسخ الاحتياطي', subtitle: 'النسخ والاستعادة', to: '/backup'),
        RowData('الترخيص والتفعيل', subtitle: 'حالة الترخيص', to: '/license'),
        RowData(
          'تحديث التطبيق',
          subtitle: 'الإصدار الحالي',
          to: '/settings/update',
        ),
        RowData(
          'حول دكاني والدعم',
          subtitle: 'حقوق التطوير',
          to: '/settings/about',
        ),
      ], height: 66),
    ],
  );
}

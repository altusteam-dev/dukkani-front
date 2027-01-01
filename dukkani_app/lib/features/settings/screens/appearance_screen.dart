import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../core/theme/app_theme_mode.dart';

/// المظهر (10.08). The choice applies at once.
class AppearanceScreen extends StatelessWidget {
  const AppearanceScreen({super.key});

  static const _modes = [ThemeMode.light, ThemeMode.dark, ThemeMode.system];

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'المظهر',
    action: const AppButton('حفظ المظهر', to: '/settings'),
    children: [
      const FieldLabel('مظهر التطبيق', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('فاتح'), Choice('داكن'), Choice('النظام')],
        columns: 3,
        selected: _modes.indexOf(appThemeMode.value),
        onChanged: (index) => appThemeMode.value = _modes[index],
      ),
      const Gap(12),
      const SectionTitle('معاينة المظهر', line: 34, bold: true),
      const Gap(6),
      const Halves(
        _Preview(
          page: Color(0xFF202224),
          row: Color(0xFF333638),
          text: Color(0xFFFFFFFF),
        ),
        _Preview(
          page: Color(0xFFF7F6F2),
          row: Color(0xFFFFFFFF),
          text: Color(0xFF292C30),
        ),
        gap: 12,
      ),
      const Gap(12),
      const InfoNote('وضع النظام يتبع إعداد المظهر في الهاتف.', minHeight: 64),
    ],
  );
}

/// Small picture of the app. Its colours are fixed, whatever mode is on.
class _Preview extends StatelessWidget {
  const _Preview({required this.page, required this.row, required this.text});

  final Color page;
  final Color row;
  final Color text;

  @override
  Widget build(BuildContext context) => Container(
    height: 250,
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      color: page,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: context.colors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('دكّاني', style: AppText.black(18, line: 35, color: text)),
        const Gap(7),
        Container(
          height: 65,
          decoration: BoxDecoration(
            color: context.colors.brand,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        const Gap(9),
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const Gap(7),
          Container(
            height: 29,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            alignment: AlignmentDirectional.centerStart,
            decoration: BoxDecoration(
              color: row,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'فاتورة',
              style: AppText.regular(12, line: 20, color: text),
            ),
          ),
        ],
      ],
    ),
  );
}

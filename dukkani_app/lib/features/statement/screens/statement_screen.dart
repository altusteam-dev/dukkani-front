import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../widgets/statement_paper.dart';
import '../../../data/shop.dart';
import '../statement.dart';

/// كشف الحساب (90.114).
class StatementScreen extends StatefulWidget {
  const StatementScreen({super.key});

  @override
  State<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends State<StatementScreen> {
  /// Null for the whole history.
  Period? _period;

  Future<void> _pickPeriod() async {
    final period = await Navigator.of(context)
        .pushNamed<Object?>('/statement/period', arguments: _period);
    if (period == null || !mounted) return;
    setState(() => _period = period is Period ? period : null);
  }

  void _download() => showLater(context, 'حفظ الكشف');

  @override
  Widget build(BuildContext context) {
    final statement = Statement(context.shop.debtor, _period);
    return AppPage(
      title: 'كشف الحسـاب',
      centered: true,
      gap: 14,
      trailing: AppIconButton(
        AppIcons.download,
        label: 'تنزيل الكشف',
        radius: 14,
        iconSize: 20,
        onTap: _download,
      ),
      action: Row(
        spacing: 12,
        children: [
          Expanded(
            child: AppButton(
              'مشاركة كشف الحساب PDF',
              icon: AppIcons.share,
              height: 54,
              onTap: () =>
                  context.go('/statement/preview', arguments: statement),
            ),
          ),
          AppIconButton(
            AppIcons.download,
            label: 'حفظ الكشف',
            size: 54,
            iconSize: 24,
            radius: 16,
            onTap: _download,
          ),
        ],
      ),
      children: [
        _DateRange(statement, onTap: _pickPeriod),
        const Gap(12),
        const _PreviewHeader(),
        const Gap(8),
        StatementPaper(statement),
      ],
    );
  }
}

class _DateRange extends StatelessWidget {
  const _DateRange(this.statement, {required this.onTap});

  final Statement statement;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget date(String label, String value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppText.regular(11, line: 22, color: colors.textHint),
          ),
          Text(
            value,
            style: AppText.medium(15, line: 25, color: colors.textPrimary),
          ),
        ],
      ),
    );
    return TapSurface(
      color: colors.card,
      radius: 16,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 2, 14, 9),
        child: Column(
          children: [
            Row(
              spacing: 12,
              children: [
                AppIcon(AppIcons.calendarLine, size: 20, color: colors.icon),
                Expanded(
                  child: Text(
                    statement.period == null ? 'كل الحركات' : 'فترة محددة',
                    style: AppText.medium(
                      15,
                      line: 42,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
                AppIcon(AppIcons.down, size: 16, color: colors.icon),
              ],
            ),
            Divider(height: 1, color: colors.divider),
            const Gap(4),
            Row(
              children: [
                date('من تاريخ', statement.from),
                Container(width: 1, height: 34, color: colors.divider),
                const SizedBox(width: 14),
                date('إلى تاريخ', statement.to),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PreviewHeader extends StatelessWidget {
  const _PreviewHeader();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        const Expanded(
          child: SectionTitle('معاينة الكشف', size: 17, line: 30, bold: true),
        ),
        Container(
          height: 24,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: colors.neutral,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            spacing: 6,
            children: [
              Text(
                'PDF · A4',
                style: AppText.medium(11, line: 24, color: colors.textPrimary),
              ),
              AppIcon(AppIcons.document, size: 14, color: colors.icon),
            ],
          ),
        ),
      ],
    );
  }
}

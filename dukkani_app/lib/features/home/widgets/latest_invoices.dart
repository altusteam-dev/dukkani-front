import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_form.dart';
import '../../../core/widgets/app_icon.dart';
import '../models/home_data.dart';

class LatestInvoicesHeader extends StatelessWidget {
  const LatestInvoicesHeader({super.key, required this.onViewAll});

  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            container: true,
            header: true,
            child: Text(
              'آخر الفواتير',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppText.black(24, line: 40, color: colors.textPrimary),
            ),
          ),
        ),
        Semantics(
          container: true,
          button: true,
          child: InkWell(
            onTap: onViewAll,
            borderRadius: BorderRadius.circular(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 92, minHeight: 48),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.end,
                spacing: 5,
                children: [
                  Text(
                    'عرض الكل',
                    style: AppText.medium(
                      13,
                      line: 24,
                      color: colors.textPrimary,
                    ),
                  ),
                  AppIcon(
                    AppIcons.chevronLeft,
                    size: 15,
                    color: colors.icon,
                    opacity: .73,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Searches in the invoices listed below it.
class InvoiceSearchField extends StatelessWidget {
  const InvoiceSearchField({super.key, required this.onChanged});

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) =>
      SearchField('ابحث عن فاتورة', radius: 15, onChanged: onChanged);
}

class NoInvoicesFound extends StatelessWidget {
  const NoInvoicesFound({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 16),
    child: Text(
      'لا توجد فاتورة بهذا الاسم أو الرقم.',
      textAlign: TextAlign.center,
      style: AppText.regular(14, line: 24, color: context.colors.textHint),
    ),
  );
}

class InvoiceRow extends StatelessWidget {
  const InvoiceRow({super.key, required this.invoice, required this.onTap});

  final InvoiceSummary invoice;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      container: true,
      button: true,
      child: InkWell(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 72),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: colors.divider)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                margin: const EdgeInsets.only(top: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.iconTile,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: AppIcon(AppIcons.receipt, size: 20, color: colors.icon),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 9),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        invoice.customer,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.medium(
                          16,
                          line: 27,
                          color: colors.textPrimary,
                        ),
                      ),
                      Text(
                        '#${invoice.number}  ·  ${invoice.time}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.regular(
                          11,
                          line: 22,
                          color: colors.textHint,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  spacing: 3,
                  children: [
                    Text(
                      '${invoice.amount} ل.س',
                      style: AppText.bold(
                        15,
                        line: 28,
                        color: colors.textPrimary,
                      ),
                    ),
                    _StatusBadge(status: invoice.status),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});

  final PaymentStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final (badge, minWidth) = switch (status) {
      PaymentStatus.paid => (colors.success, 61.0),
      PaymentStatus.partial => (colors.warning, 44.0),
      PaymentStatus.debt => (colors.danger, 44.0),
    };
    return Container(
      constraints: BoxConstraints(minWidth: minWidth),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: badge.background,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        status.label,
        textAlign: TextAlign.center,
        style: AppText.medium(11, line: 22, color: badge.text),
      ),
    );
  }
}

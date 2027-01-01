import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/shop_store.dart';
import '../demo/invoice_design_demo.dart';
import '../models/shop_data.dart';

/// تخصيص الفاتورة (09.05).
class InvoiceDesignScreen extends StatefulWidget {
  const InvoiceDesignScreen({super.key});

  @override
  State<InvoiceDesignScreen> createState() => _InvoiceDesignScreenState();
}

class _InvoiceDesignScreenState extends State<InvoiceDesignScreen> {
  final _saved = invoiceDesignStore.value;
  late var _design = _saved;

  void _change(InvoiceDesign design) => setState(() => _design = design);

  void _save() {
    invoiceDesignStore.value = _design;
    showNote(context, 'حُفظ شكل الفاتورة');
    context.go('/shop');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تخصيص الفاتورة',
    action: AppButton('حفظ الإعدادات', onTap: _save),
    children: [
      SwitchRow(
        'إظهار اسم المالك',
        value: _saved.showOwner,
        onChanged: (on) => _change(_design.copyWith(showOwner: on)),
      ),
      const Gap(8),
      SwitchRow(
        'إظهار رقم الهاتف',
        value: _saved.showPhone,
        onChanged: (on) => _change(_design.copyWith(showPhone: on)),
      ),
      const Gap(8),
      SwitchRow(
        'إظهار العنوان',
        value: _saved.showAddress,
        onChanged: (on) => _change(_design.copyWith(showAddress: on)),
      ),
      const Gap(8),
      AppField(
        label: 'العبارة الختامية',
        value: _saved.closing,
        height: 86,
        onChanged: (text) => _change(_design.copyWith(closing: text)),
      ),
      const Gap(12),
      const SectionTitle('معاينة الفاتورة', line: 34, bold: true),
      const Gap(6),
      _Preview(_design),
    ],
  );
}

/// Printed invoice. Paper stays white in both modes.
class _Preview extends StatelessWidget {
  const _Preview(this.design);

  final InvoiceDesign design;

  @override
  Widget build(BuildContext context) {
    const colors = AppColors.light;
    final muted = AppText.regular(13, line: 28, color: colors.textMuted);
    final item = AppText.medium(14, line: 30, color: colors.textPrimary);
    final shop = shopStore.value;
    final divider = Divider(height: 1, color: colors.border);
    return Center(
      child: Container(
        width: 272,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 20),
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              shop.name,
              textAlign: TextAlign.center,
              style: AppText.black(20, line: 36, color: colors.textPrimary),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: Column(
                children: [
                  for (final (shown, text) in [
                    (design.showOwner, shop.owner),
                    (design.showPhone, shop.phone),
                    (design.showAddress, shop.address),
                  ])
                    if (shown && text.isNotEmpty)
                      Text(text, textAlign: TextAlign.center, style: muted),
                ],
              ),
            ),
            Text(
              InvoiceDesignDemo.invoice,
              textAlign: TextAlign.center,
              style: muted,
            ),
            const Gap(8),
            divider,
            const Gap(10),
            Row(
              children: [
                Expanded(child: Text(InvoiceDesignDemo.item, style: item)),
                Text(InvoiceDesignDemo.itemTotal, style: item),
              ],
            ),
            const Gap(13),
            divider,
            const Gap(9),
            Text(
              InvoiceDesignDemo.total,
              style: AppText.bold(16, line: 34, color: colors.textPrimary),
            ),
            const Gap(12),
            Text(design.closing, textAlign: TextAlign.center, style: muted),
          ],
        ),
      ),
    );
  }
}

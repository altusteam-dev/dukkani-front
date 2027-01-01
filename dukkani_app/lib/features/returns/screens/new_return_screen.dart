import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// النوع (06.24).
class NewReturnScreen extends StatelessWidget {
  const NewReturnScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'مرتجع جديد',
    titleSize: 26,
    children: [
      SectionTitle('نوع المرتجع'),
      const Gap(16),
      OptionCard(
        icon: AppIcons.receipt,
        title: 'مرتجع بيع',
        subtitle: 'إرجاع منتج من فاتورة مبيعات',
        to: '/returns/sale/invoice',
      ),
      const Gap(14),
      OptionCard(
        icon: AppIcons.receipt,
        title: 'مرتجع شراء',
        subtitle: 'إرجاع بضاعة من فاتورة شراء',
        to: '/returns/purchase/invoice',
      ),
      const Gap(14),
      OptionCard(
        icon: AppIcons.receipt,
        title: 'مرتجع مستقل',
        subtitle: 'عند تعذر تحديد فاتورة البيع',
        to: '/returns/standalone',
      ),
      const Gap(36),
      InfoNote(
        'اختر المرتجع المستقل فقط إذا تعذر تحديد الفاتورة.',
        tone: Tone.caution,
        size: 12,
        minHeight: 52,
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// سعر الصرف غير متوفر (10.19).
class RateUnavailableScreen extends StatefulWidget {
  const RateUnavailableScreen({super.key});

  @override
  State<RateUnavailableScreen> createState() => _RateUnavailableScreenState();
}

class _RateUnavailableScreenState extends State<RateUnavailableScreen>
    with Inputs {
  @override
  Widget build(BuildContext context) {
    final field = input('rate');
    return AppPage(
      title: 'سعر الصرف غير متوفر',
      action: AppButton(
        'حفظ السعر اليدوي',
        enabled: number('rate') > 0,
        onTap: () {
          shop.rate.value = Rate(number('rate'), now(), manual: true);
          context.go('/settings/currencies');
        },
      ),
      children: [
        const InfoNote(
          'تعذر الاتصال ولا يوجد سعر صرف صالح محفوظ. أدخل سعراً يدوياً لإتمام العمليات التي تتطلب التحويل.',
          tone: Tone.caution,
          minHeight: 87,
        ),
        const Gap(12),
        AppField(
          label: 'ليرة سورية لكل دولار',
          hint: 'أدخل القيمة',
          controller: field,
          number: true,
        ),
        const Gap(12),
        const InfoNote('لا يتغير سعر الفواتير المعتمدة سابقاً.', minHeight: 60),
      ],
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../shop/data/shop_store.dart';
import '../../../core/remembered.dart';
import '../../../data/shop.dart';

/// إعداد المحل: بيانات المحل (90.03 و90.04 و90.05) ثم إعدادات البيع (90.06
/// و90.07 و90.08)، خطوتان في شاشة واحدة.
class SetupFlow extends StatefulWidget {
  const SetupFlow({
    super.key,
    this.step = 0,
    this.filled = false,
    this.showError = false,
    this.dollars = false,
    this.manualRate = false,
  });

  /// Step to open on.
  final int step;

  /// Opens with the details saved before.
  final bool filled;

  /// Opens with the message of a missing shop name.
  final bool showError;

  /// Takes dollars too, which brings the exchange rate into the page.
  final bool dollars;
  final bool manualRate;

  @override
  State<SetupFlow> createState() => _SetupFlowState();
}

class _SetupFlowState extends State<SetupFlow> with Inputs {
  /// Details kept from before, when the setup goes on.
  late final _saved = widget.filled ? shopStore.value : null;
  late String _name = _saved?.name ?? '';
  late bool _missing = widget.showError;
  late bool _dollars = widget.dollars;
  late bool _manual = widget.manualRate;

  @override
  Widget build(BuildContext context) => StepFlow(
    count: 2,
    initial: widget.step,
    barHeight: 5,
    steps: [_shop(context), _sale()],
  );

  void _rename(String text) => setState(() {
    // Emptying the name again says that it is required.
    _missing = text.trim().isEmpty;
    _name = text.trim();
  });

  /// The rate by hand counts once the setup ends.
  void _finish() {
    remember('sale.dollars', _dollars);
    if (_dollars && _manual && number('rate') > 0) {
      shop.rate.value = Rate(number('rate'), now(), manual: true);
    }
  }

  void _save() {
    shopStore.value = shopStore.value.copyWith(
      name: _name,
      owner: text('owner'),
      phone: text('phone'),
      address: text('address'),
    );
  }

  FlowStep _shop(BuildContext context) => FlowStep(
    title: 'بيانات محلك',
    number: 1,
    action: Builder(
      builder: (context) => AppButton(
        'متابعة',
        enabled: _name.isNotEmpty,
        onTap: () {
          _save();
          StepFlow.of(context).next();
        },
      ),
    ),
    children: [
      const Gap(12),
      AppField(
        bordered: true,
        label: 'اسم المحل *',
        value: _saved?.name,
        outline: _missing
            ? BorderSide(color: context.colors.danger.text, width: 1.5)
            : null,
        onChanged: _rename,
        hint: 'أدخل القيمة',
        height: 52,
      ),
      InPlace(
        value: _missing,
        child: _missing
            ? const Padding(
                padding: EdgeInsets.only(top: 4),
                child: BodyText(
                  'اسم المحل مطلوب.',
                  size: 12,
                  line: 27,
                  tone: Tone.critical,
                ),
              )
            : null,
      ),
      Gap(_missing ? 5 : 12),
      AppField(
        bordered: true,
        label: 'اسم المالك — اختياري',
        controller: input('owner', _saved?.owner),
        hint: 'أدخل القيمة',
        height: 52,
      ),
      const Gap(12),
      AppField(
        bordered: true,
        label: 'رقم الهاتف — اختياري',
        controller: input('phone', _saved?.phone),
        hint: 'أدخل القيمة',
        height: 52,
      ),
      const Gap(12),
      AppField(
        bordered: true,
        label: 'العنوان — اختياري',
        controller: input('address', _saved?.address),
        hint: 'أدخل القيمة',
        height: 52,
      ),
      const Gap(12),
      const InfoNote('يمكن تعديل هذه البيانات لاحقاً.', minHeight: 64),
    ],
  );

  FlowStep _sale() => FlowStep(
    title: 'إعدادات البيع',
    number: 2,
    action: FinishFlowButton(
      'إكمال الإعداد',
      onFinish: _finish,
      to: '/setup/done',
      leaving: '/setup',
    ),
    children: [
      const Gap(12),
      const FieldLabel('عملات القبض', line: 28),
      const Gap(6),
      ChoiceGroup(
        const [Choice('الليرة فقط'), Choice('الليرة والدولار')],
        selected: _dollars ? 1 : 0,
        gap: 8,
        height: 46,
        onChanged: (index) => setState(() => _dollars = index == 1),
      ),
      const Gap(12),
      InPlace(value: _dollars, child: _dollars ? _rate() : null),
      const SectionTitle('إعدادات المسح', size: 18, line: 34),
      const Gap(8),
      const SwitchRow('المسح المتتابع', keep: 'scan.continuous'),
      const Gap(8),
      const SwitchRow('صوت المسح', keep: 'scan.sound'),
      const Gap(8),
      const SwitchRow('الاهتزاز', keep: 'scan.vibrate'),
      const Gap(8),
      const SectionTitle('وسائل الدفع', size: 18, line: 34),
      const Gap(8),
      const SwitchRow('الدفع النقدي', keep: 'sale.cash'),
      const Gap(8),
      const SwitchRow('شام كاش', keep: 'sale.sham'),
      const Gap(8),
      const SectionTitle('خيارات البيع', size: 18, line: 34),
      const Gap(8),
      const SwitchRow('البيع بالدين', keep: 'sale.debt'),
      const Gap(8),
      const SwitchRow('تعديل سعر البيع', keep: 'sale.price'),
      const Gap(8),
      const SwitchRow('الخصومات', keep: 'sale.discount'),
      const Gap(8),
      const SwitchRow('الإكرامية', keep: 'sale.tip'),
    ],
  );

  Widget _rate() => Stacked([
    const FieldLabel('سعر الصرف', line: 28),
    const Gap(6),
    ChoiceGroup(
      const [Choice('تلقائي'), Choice('يدوي')],
      selected: _manual ? 1 : 0,
      gap: 8,
      height: 46,
      onChanged: (index) => setState(() => _manual = index == 1),
    ),
    const Gap(12),
    InPlace(
      value: _manual,
      child: _manual
          ? AppField(
              bordered: true,
              label: 'ليرة لكل دولار',
              controller: input('rate', rateText(shop.rate.value.value)),
              height: 52,
              number: true,
            )
          : const InfoNote(
              'يستخدم آخر سعر صالح عند انقطاع الاتصال، أو يطلب سعراً يدوياً عند الحاجة.',
              minHeight: 72,
            ),
    ),
    const Gap(12),
  ]);
}

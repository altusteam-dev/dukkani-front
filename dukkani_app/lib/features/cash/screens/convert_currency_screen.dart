import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تحويل العملات (09.11).
class ConvertCurrencyScreen extends StatefulWidget {
  const ConvertCurrencyScreen({super.key});

  @override
  State<ConvertCurrencyScreen> createState() => _ConvertCurrencyScreenState();
}

class _ConvertCurrencyScreenState extends State<ConvertCurrencyScreen>
    with Inputs {
  bool _toPounds = true;

  num get _rate => number('rate');
  num get _usd => _toPounds
      ? number('usd')
      : _rate == 0
      ? 0
      : (number('syp') / _rate * 100).round() / 100;
  num get _syp => _toPounds ? _usd * _rate : number('syp');

  void _save() {
    shop.convert(
      Conversion(toPounds: _toPounds, usd: _usd, rate: _rate, time: now()),
    );
    showNote(context, 'سُجّل التحويل');
    context.finish('/cash/conversions', leaving: '/cash/convert');
  }

  @override
  Widget build(BuildContext context) {
    final shop = context.shop;
    input('rate', rateText(shop.rate.value.value));
    final sign = _toPounds ? 1 : -1;
    final usdLeft = shop.balance(Account.dollars) - sign * _usd;
    final sypLeft = shop.balance(Account.pounds) + sign * _syp;
    final enough = usdLeft >= 0 && sypLeft >= 0;
    return AppPage(
      title: 'تحويل العملات',
      action: AppButton(
        'تأكيد التحويل',
        enabled: _usd > 0 && _syp > 0 && enough,
        onTap: _save,
      ),
      children: [
        const FieldLabel('اتجاه التحويل', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('دولار إلى ليرة'), Choice('ليرة إلى دولار')],
          selected: _toPounds ? 0 : 1,
          onChanged: (index) => setState(() => _toPounds = index == 0),
        ),
        const Gap(12),
        InPlace(
          value: _toPounds,
          child: AppField(
            label: _toPounds
                ? 'المبلغ المحول بالدولار'
                : 'المبلغ المحول بالليرة',
            hint: '0',
            controller: input(_toPounds ? 'usd' : 'syp'),
            number: true,
          ),
        ),
        const Gap(12),
        AppField(
          label: 'سعر الصرف الفعلي',
          controller: input('rate'),
          number: true,
        ),
        const Gap(12),
        SummaryCard(
          SummaryData(
            'المبلغ المقابل',
            _toPounds ? pounds(_syp) : dollars(_usd),
            'تحويل نقدي بين رصيدَي العملات',
          ),
          icon: AppIcons.settings,
        ),
        const Gap(12),
        RowList([
          RowData(
            'رصيد الدولار بعد التحويل',
            value: signed(usdLeft, plus: false, as: dollars),
            tone: usdLeft < 0 ? Tone.critical : Tone.neutral,
          ),
          RowData(
            'رصيد الليرة بعد التحويل',
            value: signed(sypLeft, plus: false, as: pounds),
            tone: sypLeft < 0 ? Tone.critical : Tone.neutral,
          ),
        ]),
        const Gap(8),
        InfoNote(
          enough
              ? 'لا يؤثر التحويل على المبيعات أو الربح أو المصروفات.'
              : 'المبلغ أكبر من الرصيد المتوفر.',
          tone: enough ? Tone.neutral : Tone.critical,
          minHeight: 64,
        ),
      ],
    );
  }
}

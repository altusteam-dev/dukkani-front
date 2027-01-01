import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تم اعتماد المرتجع (06.23).
class ReturnDoneScreen extends StatelessWidget {
  const ReturnDoneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final item = context.shop.goodsReturn;
    return AppPage(
      title: 'تم اعتماد المرتجع',
      gap: 40,
      action: AppButton('عرض التفاصيل', to: '/returns/details'),
      children: [
        ResultIcon(AppIcons.check),
        const Gap(16),
        Text(
          'تم تسجيل المرتجع',
          textAlign: TextAlign.center,
          style: AppText.black(23, line: 46, color: context.colors.textPrimary),
        ),
        SizedBox(
          height: 30,
          child: Center(
            child: BodyText('#${item.number}', size: 13, center: true),
          ),
        ),
        const Gap(14),
        RowList(
          [
            RowData(
              'قيمة الرد',
              value: pounds((item.refund ?? item.total).abs()),
            ),
            RowData('الكمية المرتجعة', value: amountOf(item.lines.pieces)),
            RowData('وسيلة الرد', value: item.method),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
        AppButton.card('مرتجع جديد', to: '/returns/new'),
      ],
    );
  }
}

import 'package:flutter/widgets.dart';

import '../../core/widgets/kit.dart';
import '../../core/remembered.dart';
import '../../data/shop.dart';
import 'sale_sheets.dart';

/// 90.42 | مراجعة الفاتورة
class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  void _pay(BuildContext context) => shop.expiredInDraft == null
      ? payForDraft(context)
      : context.go('/sale/expiry-warning');

  @override
  Widget build(BuildContext context) {
    final draft = context.shop.draft.value;
    return AppPage(
      title: 'مراجعة الفاتورة',
      action: AppButton(
        'متابعة للدفع',
        enabled: !draft.isEmpty,
        onTap: () => _pay(context),
      ),
      children: [
        if (draft.isEmpty)
          const BodyText('لا توجد منتجات في الفاتورة', center: true, line: 48),
        RowList(height: 72, gap: 10, [
          for (final line in draft.lines)
            RowData(
              line.name,
              subtitle: '${money(line.quantity)} × ${pounds(line.price)}',
              value: pounds(line.total),
              onTap: () => editDraftLine(context, line),
            ),
        ]),
        const Gap(10),
        const AppButton.card('إضافة منتجات أخرى', to: '/sale/add-products'),
        const Gap(12),
        if (recall('sale.discount', true)) ...[
          const AppButton.card('إضافة خصم', to: '/sale/discount'),
          const Gap(12),
        ],
        RowList(height: 54, gap: 10, [
          RowData('المجموع قبل الخصم', value: pounds(draft.subtotal)),
          RowData('الخصم', value: pounds(draft.discountValue)),
        ]),
        const Gap(10),
        SummaryCard(
          SummaryData(
            'صافي المستحق',
            pounds(draft.total),
            draft.isEmpty ? '' : draft.countLabel,
          ),
        ),
      ],
    );
  }
}

/// 90.43 | خصم الفاتورة
class DiscountScreen extends StatefulWidget {
  const DiscountScreen({super.key});

  @override
  State<DiscountScreen> createState() => _DiscountScreenState();
}

class _DiscountScreenState extends State<DiscountScreen> with Inputs {
  late bool _percent = shop.draft.value.percent;

  @override
  Widget build(BuildContext context) {
    final draft = context.shop.draft.value;
    final start = draft.discount == 0 ? null : draft.discount;
    input('amount', draft.percent ? null : start);
    input('share', draft.percent ? start : null);
    final changed = draft.copyWith(
      percent: _percent,
      discount: number(_percent ? 'share' : 'amount'),
    );
    return AppPage(
      title: 'خصم الفاتورة',
      action: AppButton(
        'تطبيق الخصم',
        onTap: () {
          shop.draft.value = changed;
          context.go('/sale/review');
        },
      ),
      children: [
        const FieldLabel('نوع الخصم', line: 28),
        const Gap(6),
        ChoiceView(
          const ['مبلغ ثابت', 'نسبة مئوية'],
          gap: 8,
          selected: _percent ? 1 : 0,
          onChanged: (index) => setState(() => _percent = index == 1),
          builder: (index) => Stacked([
            AppField(
              label: index == 0 ? 'قيمة الخصم' : 'نسبة الخصم %',
              hint: 'أدخل القيمة',
              controller: input(index == 0 ? 'amount' : 'share'),
              number: true,
            ),
            const Gap(12),
            ListRow(
              RowData('الإجمالي قبل الخصم', value: money(draft.subtotal)),
              height: 54,
            ),
            const Gap(10),
            SummaryCard(
              SummaryData(
                'الصافي بعد الخصم',
                pounds(changed.total),
                'قيمة الخصم ${pounds(changed.discountValue)}',
              ),
            ),
          ]),
        ),
      ],
    );
  }
}

/// 90.54 | تحديث أسعار المسودة
class DraftPricesScreen extends StatelessWidget {
  const DraftPricesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final draft = context.shop.draft.value;
    final old = shop.oldPrices.toList();
    num priceOf(Line line) =>
        shop.productById(line.productId)?.price ?? line.price;
    final updated = draft.copyWith(
      lines: [
        for (final line in draft.lines) line.copyWith(price: priceOf(line)),
      ],
    );
    return AppPage(
      title: 'تحديث أسعار المسودة',
      action: AppButton(
        'اعتماد الأسعار المحدثة',
        onTap: () {
          shop.draft.value = updated;
          context.finish('/sale/review', leaving: '/sale/draft');
        },
      ),
      children: [
        const InfoNote(
          'تغير سعر منتج منذ تعليق الفاتورة.',
          tone: Tone.caution,
          minHeight: 60,
        ),
        const Gap(12),
        for (final line in old) ...[
          ListRow(
            RowData(
              line.name,
              subtitle: 'السعر السابق والجديد',
              value: '${money(line.price)} ← ${money(priceOf(line))}',
            ),
            height: 72,
          ),
          const Gap(10),
        ],
        ListRow(
          RowData('الإجمالي السابق', value: pounds(draft.total)),
          height: 54,
        ),
        const Gap(10),
        SummaryCard(SummaryData('الإجمالي المحدث', pounds(updated.total), '')),
        const Gap(12),
        const InfoNote(
          'تراجع الأسعار اليدوية والخصومات قبل الاعتماد.',
          minHeight: 66,
        ),
      ],
    );
  }
}

/// 90.56 | لا يمكن إكمال البيع
class SaleBlockedScreen extends StatelessWidget {
  const SaleBlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final line = context.shop.shortLines.firstOrNull;
    final product = line == null
        ? shop.product
        : shop.productById(line.productId) ?? shop.product;
    return AppPage(
      title: 'لا يمكن إكمال البيع',
      action: const AppButton('تعديل الكميات', to: '/sale/review'),
      children: [
        SummaryCard(
          SummaryData(
            'الكمية غير متوفرة · ${product.name}',
            amountOf(product.stock, product.unit),
            'وضع منع المخزون السالب',
          ),
          tone: Tone.critical,
        ),
        const Gap(12),
        const InfoNote(
          'خفّض كمية البيع أو سجل عملية شراء قبل اعتماد الفاتورة.',
          tone: Tone.caution,
          minHeight: 66,
        ),
      ],
    );
  }
}

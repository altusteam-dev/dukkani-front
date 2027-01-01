import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/widgets/kit.dart';
import 'data/sale_demo_data.dart';
import 'models/sale_models.dart';
import 'widgets/sheet_limit.dart';
import '../../core/remembered.dart';
import '../../data/shop.dart';

/// Opens the sheet that changes [line] of the sale being made.
void editDraftLine(BuildContext context, Line line) => context.go(
  '/sale/edit-item',
  arguments: LineEdit(
    line,
    (changed) =>
        shop.draft.value = shop.draft.value.edit(line.productId, changed),
  ),
);

/// 02.04 | إدخال الباركود
class EnterBarcodeSheet extends StatefulWidget {
  const EnterBarcodeSheet({super.key, this.pick = false});

  /// Returns the barcode instead of opening the results.
  final bool pick;

  @override
  State<EnterBarcodeSheet> createState() => _EnterBarcodeSheetState();
}

class _EnterBarcodeSheetState extends State<EnterBarcodeSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _search() {
    final barcode = _controller.text;
    if (barcode.isEmpty) return;
    final product = shop.productByBarcode(barcode);
    final forNew = ModalRoute.of(context)?.settings.arguments == newBarcode;
    if (widget.pick && (product != null || forNew)) {
      return Navigator.of(context).pop<Object?>(barcode);
    }
    if (product == null) {
      return context.go('/sale/unknown-barcode', arguments: barcode);
    }
    if (AppRouteStack.instance.contains('/sale/scan')) {
      // A typed barcode counts as a scanned one.
      shop.draft.value = shop.draft.value.scan(product);
      return context.back();
    }
    context.go('/sale/search-results', arguments: barcode);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppSheet(
      title: 'إدخال الباركود',
      action: TapSurface(
        color: colors.brand,
        radius: 14,
        onTap: _search,
        child: Text(
          'بحث عن المنتج',
          textAlign: TextAlign.center,
          style: AppText.bold(15, line: 52, color: colors.onBrand),
        ),
      ),
      children: [
        const BodyText('أدخل رقم الباركود للبحث عن المنتج.', line: 30),
        const Gap(12),
        Container(
          constraints: const BoxConstraints(minHeight: 56),
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: colors.card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: colors.brand, width: 1.5),
          ),
          child: Row(
            spacing: 16,
            children: [
              AppIcon(AppIcons.scan, size: 22, color: colors.icon),
              Expanded(
                child: Semantics(
                  label: 'رقم الباركود',
                  child: TextField(
                    controller: _controller,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.left,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _search(),
                    cursorColor: colors.textPrimary,
                    cursorHeight: AppText.cursor(18),
                    style: AppText.bold(
                      18,
                      line: 30,
                      color: colors.textPrimary,
                    ),
                    decoration: const InputDecoration.collapsed(
                      hintText: sampleBarcode,
                      hintTextDirection: TextDirection.ltr,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const Gap(37),
      ],
    );
  }
}

/// 02.03 | باركود غير معروف
class UnknownBarcodeSheet extends StatelessWidget {
  const UnknownBarcodeSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final barcode = switch (ModalRoute.of(context)?.settings.arguments) {
      final String typed => typed,
      _ => demoUnknownBarcode,
    };
    return AppSheet(
      title: 'باركود غير معروف',
      children: [
        ListRow(RowData('الباركود', value: barcode), height: 54),
        const Gap(10),
        const InfoNote(
          'المنتج غير مسجل في قاعدة البيانات المحلية.',
          tone: Tone.caution,
          minHeight: 66,
        ),
        const Gap(12),
        const AppButton.card('البحث اليدوي عن المنتج', to: '/sale/manual'),
        const Gap(12),
        AppButton(
          'إضافة منتج جديد',
          height: 48,
          onTap: () => context.go('/products/add-scanned', arguments: barcode),
        ),
        const Gap(12),
        AppButton.card('متابعة المسح', onTap: context.back),
        const Gap(4),
      ],
    );
  }
}

/// 90.67 | تعديل بند
class EditItemSheet extends StatefulWidget {
  const EditItemSheet({super.key});

  @override
  State<EditItemSheet> createState() => _EditItemSheetState();
}

class _EditItemSheetState extends State<EditItemSheet> with Inputs {
  late final LineEdit _edit = switch (ModalRoute.of(context)
      ?.settings
      .arguments) {
    final LineEdit edit => edit,
    _ => LineEdit(
      shop.draft.value.lines.firstOrNull ??
          Line(shop.product.id, shop.product.name, 1, shop.product.price),
      (_) {},
    ),
  };
  late final Product? _product = shop.productById(_edit.line.productId);
  int _discount = 0;

  /// Pieces in the chosen unit.
  num get _units =>
      _product?.packs
          .where((pack) => pack.name == text('unit'))
          .firstOrNull
          ?.units ??
      1;

  num get _before => number('quantity') * number('price');
  num get _total {
    final off = switch (_discount) {
      1 => number('off'),
      2 => _before * number('off') / 100,
      _ => 0,
    };
    return off > _before ? 0 : _before - off;
  }

  /// Moves the price to the unit that was picked.
  void _pickUnit(String unit) {
    final pack = _product?.packs.where((p) => p.name == unit).firstOrNull;
    input('price').text = money(pack?.price ?? _product?.price ?? 0);
  }

  void _save(bool keep) {
    final pieces = number('quantity') * _units;
    _edit.save(
      keep && pieces > 0
          ? _edit.line.copyWith(quantity: pieces, price: _total / pieces)
          : null,
    );
    context.back();
  }

  @override
  Widget build(BuildContext context) {
    final line = _edit.line;
    return SheetLimit(
      height: 690,
      child: AppSheet(
        title: 'تعديل بند',
        action: AppButton(
          'حفظ التعديل',
          enabled: number('quantity') > 0,
          onTap: () => _save(true),
        ),
        children: [
          ListRow(
            RowData(
              line.name,
              subtitle: '${pounds(line.price)} / ${line.unit}',
            ),
            height: 72,
          ),
          const Gap(10),
          AppField(
            label: 'الكمية',
            controller: input('quantity', line.quantity),
            number: true,
          ),
          const Gap(12),
          AppField.picker(
            label: 'الوحدة',
            options: [line.unit, ...?_product?.packs.map((p) => p.name)],
            controller: input('unit', line.unit),
            onPicked: _pickUnit,
          ),
          const Gap(12),
          if (recall('sale.price', true)) ...[
            AppField(
              label: 'سعر البيع لهذا البند',
              controller: input('price', line.price),
              number: true,
            ),
            const Gap(12),
          ],
          if (recall('sale.discount', true)) ...[
            const FieldLabel('نوع الخصم', line: 28),
            const Gap(6),
            ChoiceView(
              const ['بدون', 'مبلغ', 'نسبة'],
              columns: 3,
              gap: 8,
              onChanged: (index) => setState(() => _discount = index),
              builder: (index) => index == 0
                  ? null
                  : Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: AppField(
                        label: index == 1 ? 'قيمة الخصم' : 'نسبة الخصم %',
                        hint: 'أدخل القيمة',
                        controller: input('off'),
                        number: true,
                      ),
                    ),
            ),
          ],
          ListRow(RowData('إجمالي البند', value: pounds(_total)), height: 54),
          const Gap(10),
          AppButton.danger('حذف البند', height: 48, onTap: () => _save(false)),
          const Gap(12),
        ],
      ),
    );
  }
}

/// 90.68 | خيارات الفاتورة
class InvoiceOptionsSheet extends StatelessWidget {
  const InvoiceOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) => AppSheet(
    title: 'خيارات الفاتورة',
    children: [
      AppButton.card(
        'تعليق الفاتورة',
        enabled: !context.shop.draft.value.isEmpty,
        onTap: () {
          shop.holdDraft();
          context.finish('/sales/held', leaving: '/sale/');
        },
      ),
      const Gap(12),
      AppButton.card('متابعة البيع', onTap: context.back),
      const Gap(12),
      const AppButton.danger(
        'إلغاء المسودة',
        height: 48,
        to: '/sale/cancel-draft',
      ),
      const Gap(66),
    ],
  );
}

/// 90.69 | إلغاء المسودة. Drops the sale being made, or the held one that the
/// sheet was opened with.
class CancelDraftSheet extends StatelessWidget {
  const CancelDraftSheet({super.key});

  void _cancel(BuildContext context) {
    final held = ModalRoute.of(context)?.settings.arguments;
    if (held is HeldSale) {
      shop.dropHeld(held);
      return context.back();
    }
    shop.startDraft();
    context.go('/');
  }

  @override
  Widget build(BuildContext context) => AppSheet(
    title: 'إلغاء المسودة',
    action: AppButton.danger('تأكيد الإلغاء', onTap: () => _cancel(context)),
    children: [
      const InfoNote(
        'سيتم حذف مسودة البيع دون تسجيل أي حركة مالية أو مخزنية.',
        tone: Tone.critical,
        minHeight: 66,
      ),
      const Gap(12),
      AppButton.card('العودة إلى الفاتورة', onTap: context.back),
      const Gap(30),
    ],
  );
}

/// 90.55 | المخزون غير كافٍ
class LowStockSheet extends StatelessWidget {
  const LowStockSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final lines = context.shop.shortLines.toList();
    final line =
        lines.firstOrNull ??
        Line(shop.product.id, shop.product.name, 1, shop.product.price);
    final stock = shop.productById(line.productId)?.stock ?? 0;
    return SheetLimit(
      height: 520,
      child: AppSheet(
        title: 'المخزون غير كافٍ',
        action: const AppButton('تأكيد ومتابعة البيع', to: '/sale/checkout'),
        children: [
          ListRow(
            RowData(
              line.name,
              subtitle: 'المتوفر في المخزون',
              value: signed(stock, plus: false),
            ),
            height: 72,
          ),
          const Gap(10),
          ListRow(
            RowData('الكمية المطلوبة', value: money(line.quantity)),
            height: 54,
          ),
          const Gap(10),
          SummaryCard(
            SummaryData(
              'المخزون بعد البيع',
              signed(stock - line.quantity, plus: false),
              'وفق وضع السماح',
            ),
            tone: Tone.critical,
          ),
          const Gap(12),
          InfoNote(
            lines.length > 1
                ? 'كميات ${lines.length} منتجات أكبر من المخزون. ستبقى تكلفة الكمية غير المغطاة مؤقتة حتى تسويتها بالشراء.'
                : 'ستبقى تكلفة الكمية غير المغطاة مؤقتة حتى تسويتها بالشراء.',
            tone: Tone.caution,
            minHeight: 66,
          ),
        ],
      ),
    );
  }
}

/// Where a reviewed sale goes: to the payment, unless the stock stops it.
void payForDraft(BuildContext context) {
  if (shop.shortLines.isEmpty) return context.go('/sale/checkout');
  context.go(
    recall('stock.policy', 0) == 1 ? '/sale/blocked' : '/sale/low-stock',
  );
}

/// 90.57 | تنبيه صلاحية المنتج
class ExpiryWarningSheet extends StatelessWidget {
  const ExpiryWarningSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final expired = context.shop.expiredInDraft;
    final product = expired?.$1 ?? shop.product;
    final batch = expired?.$2 ?? product.batches.firstOrNull;
    return SheetLimit(
      height: 450,
      child: AppSheet(
        title: 'تنبيه صلاحية المنتج',
        action: AppButton(
          'متابعة بعد المراجعة',
          onTap: () => payForDraft(context),
        ),
        children: [
          ListRow(
            RowData(product.name, subtitle: batch?.name ?? 'دفعة بلا تاريخ'),
            height: 72,
          ),
          const Gap(10),
          ListRow(
            RowData(
              'تاريخ الصلاحية',
              value: batch?.expiry?.numeric ?? 'غير معروف',
            ),
            height: 54,
          ),
          const Gap(10),
          const InfoNote(
            'هذه الدفعة منتهية الصلاحية. راجع المنتج قبل متابعة العملية.',
            tone: Tone.caution,
            minHeight: 66,
          ),
          const Gap(12),
          AppButton.card(
            'إزالة المنتج من الفاتورة',
            onTap: () {
              shop.draft.value = shop.draft.value.put(product, 0);
              context.back();
            },
          ),
        ],
      ),
    );
  }
}

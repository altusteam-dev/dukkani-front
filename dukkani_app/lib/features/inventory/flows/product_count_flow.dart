import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../products/data/category_store.dart';
import '../../products/widgets/scan_product.dart';
import '../widgets/count_lines.dart';

/// جرد المنتجات: النطاق (09.34) ثم العد (09.35) ثم المراجعة (09.37).
/// Opens with a [ProductCount] to go on with one that was put aside.
class ProductCountFlow extends StatefulWidget {
  const ProductCountFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<ProductCountFlow> createState() => _ProductCountFlowState();
}

class _ProductCountFlowState extends State<ProductCountFlow> with Inputs {
  final _flow = GlobalKey<StepFlowState>();
  int _scope = 1;

  /// The count being made. Null until it starts.
  ProductCount? _count;
  bool _opened = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_opened) return;
    _opened = true;
    final waiting = ModalRoute.of(context)?.settings.arguments;
    input('category', 'المشروبات');
    input('product', shop.product.name);
    _count = waiting is ProductCount
        ? waiting
        : widget.step == 0
        ? null
        : shop.productCounts.value.where((c) => !c.approved).firstOrNull ??
              _newCount();
  }

  List<Product> get _products => switch (_scope) {
    0 => shop.activeProducts.toList(),
    1 => shop.productsIn(categoryStore.idOf(text('category'))).toList(),
    _ =>
      shop.activeProducts
          .where((product) => product.name == text('product'))
          .toList(),
  };

  String get _scopeName => switch (_scope) {
    0 => 'جميع المنتجات',
    1 => 'تصنيف ${text('category')}',
    _ => 'منتج محدد',
  };

  ProductCount _newCount() => ProductCount(
    number: shop.nextProductCount,
    title: switch (_scope) {
      0 => 'جرد شامل',
      1 => 'جرد ${text('category')}',
      _ => 'جرد ${text('product')}',
    },
    time: now(),
    approved: false,
    lines: [
      for (final product in _products)
        CountLine(product.id, product.name, product.stock),
    ],
  );

  void _start() {
    setState(() => _count = _newCount());
    _flow.currentState!.show(1);
  }

  Future<void> _countLine(CountLine line) async {
    final counted = await Navigator.of(context)
        .pushNamed<Object?>('/inventory/products-quantity', arguments: line);
    final count = _count;
    if (counted is! num || !mounted || count == null) return;
    final stock = shop.productById(line.productId)?.stock ?? line.recorded;
    final changed = count.copyWith(
      lines: [
        for (final item in count.lines)
          item.productId == line.productId
              ? CountLine(item.productId, item.name, stock, counted)
              : item,
      ],
    );
    setState(() => _count = changed);
    // Kept as it goes, so leaving the screen does not lose it.
    shop.saveProductCount(changed);
  }

  Future<void> _scan() async {
    final product = await scanProduct(context);
    if (product == null || !mounted) return;
    final line = _count?.lines
        .where((item) => item.productId == product.id)
        .firstOrNull;
    if (line == null) {
      showNote(
        context,
        '${product.name} خارج نطاق هذا الجرد',
        tone: Tone.caution,
      );
    } else {
      await _countLine(line);
    }
  }

  void _pause() {
    shop.saveProductCount(_count!);
    context.finish('/inventory/pending', leaving: '/inventory/products');
  }

  @override
  Widget build(BuildContext context) {
    context.shop;
    final count = _count ?? _newCount();
    return StepFlow(
      key: _flow,
      count: 3,
      initial: widget.step,
      barHeight: 5,
      steps: [_scopeStep(), _countStep(count), _reviewStep(count)],
    );
  }

  FlowStep _scopeStep() => FlowStep(
    title: 'جرد المنتجات',
    number: 1,
    action: AppButton(
      'بدء الجرد',
      enabled: _products.isNotEmpty,
      onTap: _start,
    ),
    children: [
      const Gap(8),
      const SectionTitle('حدد نطاق الجرد', line: 34, bold: true),
      const Gap(6),
      ChoiceGroup(
        const [Choice('جميع المنتجات'), Choice('تصنيف'), Choice('منتج')],
        selected: _scope,
        columns: 3,
        onChanged: (index) => setState(() => _scope = index),
      ),
      const Gap(12),
      InPlace(
        value: _scope,
        child: Stacked([
          if (_scope == 1) ...[
            AppField.picker(
              label: 'التصنيف',
              options: categoryStore.names,
              controller: input('category'),
            ),
            const Gap(12),
          ],
          if (_scope == 2) ...[
            AppField.picker(
              label: 'المنتج',
              options: [for (final p in shop.activeProducts) p.name],
              controller: input('product'),
            ),
            const Gap(12),
          ],
          SummaryCard(
            SummaryData(
              'عدد المنتجات ضمن النطاق',
              '${_products.length}',
              _scopeName,
            ),
            icon: AppIcons.inventory,
          ),
        ]),
      ),
      const Gap(12),
      const InfoNote(
        'يمكن متابعة البيع أثناء الجرد. تؤخذ الحركات اللاحقة لزمن العد في الحسبان عند المراجعة.',
        minHeight: 86,
      ),
    ],
  );

  FlowStep _countStep(ProductCount count) {
    final lines = [
      for (final line in count.lines)
        if (found(text('search'), [
          line.name,
          shop.productById(line.productId)?.barcode,
        ]))
          line,
    ];
    return FlowStep(
      title: 'عد المنتجات',
      number: 2,
      action: NextStepButton('مراجعة الجرد', enabled: count.done.isNotEmpty),
      children: [
        const Gap(8),
        SummaryCard(
          SummaryData(
            'تقدم جلسة الجرد',
            '${count.done.length} / ${count.lines.length}',
            count.title.replaceFirst('جرد ', ''),
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        SearchField('اسم المنتج أو الباركود', controller: input('search')),
        const Gap(12),
        AppButton.card('مسح الباركود', onTap: _scan),
        const Gap(12),
        if (lines.isEmpty)
          const BodyText('لا توجد نتائج مطابقة', center: true, line: 48),
        RowList([
          for (final line in lines)
            line.counted == null
                ? RowData(
                    line.name,
                    subtitle: 'لم يتم العد',
                    value: '—',
                    onTap: () => _countLine(line),
                  )
                : RowData(
                    line.name,
                    subtitle:
                        'المسجل ${money(line.recorded)} · '
                        'المعدود ${money(line.counted!)}',
                    value: signed(line.difference),
                    tone: countTone(line),
                    onTap: () => _countLine(line),
                  ),
        ], height: 66),
        const Gap(8),
        AppButton.card('تعليق الجلسة', onTap: _pause),
      ],
    );
  }

  FlowStep _reviewStep(ProductCount count) {
    final done = count.done.toList();
    final off = done.where((line) => line.difference != 0).length;
    return FlowStep(
      title: 'مراجعة جرد المنتجات',
      number: 3,
      action: FinishFlowButton(
        'اعتماد الجرد',
        to: '/inventory/products-done',
        leaving: '/inventory/products',
        enabled: done.isNotEmpty,
        onFinish: () => shop.saveProductCount(count.copyWith(approved: true)),
      ),
      children: [
        const Gap(8),
        SummaryCard(
          SummaryData(
            'المنتجات المعدودة',
            '${done.length} من ${count.lines.length}',
            '${done.length - off} مطابقة · ${countOf(off)} بفروق',
          ),
          icon: AppIcons.inventory,
        ),
        const Gap(12),
        ChoiceView(
          const ['الكل', 'الفروق', 'مطابق'],
          selected: 1,
          columns: 3,
          builder: (index) => CountLines([
            for (final line in done)
              if (index == 0 || (line.difference != 0) == (index == 1)) line,
          ]),
        ),
        const Gap(8),
        const InfoNote(
          'ستطبق التسوية على المنتجات المعدودة فقط بعد مراعاة الحركات اللاحقة للعد.',
          tone: Tone.caution,
          minHeight: 86,
        ),
        const Gap(12),
        AppField(
          label: 'ملاحظات الجرد',
          hint: 'أدخل القيمة',
          height: 86,
          controller: input('notes'),
        ),
      ],
    );
  }
}

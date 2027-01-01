import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';
import '../../../data/sample_files.dart';
import '../sample_sheet.dart';

/// استيراد المنتجات من Excel في خطوات: الملف (90.98) والورقة (90.99) والأعمدة
/// (90.100) والمعاينة (90.101) والتكرارات (90.102) والأرصدة (90.103) والاعتماد
/// (90.105). The file is a sample; what it holds really joins the products.
class ImportFlow extends StatefulWidget {
  const ImportFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<ImportFlow> createState() => _ImportFlowState();
}

class _ImportFlowState extends State<ImportFlow> with Inputs {
  static const _unmapped = 'غير مربوط';

  /// Field, the column it starts with and whether it must have one.
  static const _columns = [
    ('اسم المنتج', 'Product name', true),
    ('تكلفة الشراء', 'Cost', true),
    ('سعر البيع', 'Price', true),
    ('وحدة القياس', 'قطعة — قيمة افتراضية', true),
    ('الباركود', 'Barcode', false),
    ('الكمية', 'Stock', false),
    ('التصنيف', 'Category', false),
    ('الحد الأدنى', _unmapped, false),
  ];

  final _flow = GlobalKey<StepFlowState>();

  /// Products that stay as they are instead of taking the file's price.
  final Set<String> _skipped = {};

  /// Products whose stock becomes the one in the file.
  final Set<String> _settled = {};

  // Read once, since importing makes every new row an existing one.
  late final List<SheetRow> _matching = matchingRows.toList();
  late final List<SheetRow> _new = newRows.toList();
  late final List<SheetRow> _rejected = rejectedRows.toList();

  List<SheetRow> get _updates => [
    for (final row in _matching)
      if (!_skipped.contains(row.name)) row,
  ];

  @override
  void initState() {
    super.initState();
    input('sheet', FieldOptions.sheets.first);
    input('header', 1);
    for (final (field, column, _) in _columns) {
      input(field, column);
    }
  }

  Future<void> _pick(VoidCallback start) async {
    final file = await SampleFiles.pick(context, 'اختيار ملف Excel', const [
      SampleFiles.excel,
      SampleFiles.brokenExcel,
    ]);
    if (file == null) return;
    start();
    await Future<void>.delayed(SampleFiles.check);
    if (!mounted) return;
    if (file == SampleFiles.brokenExcel) {
      return showNote(context, 'لا توجد بيانات في الملف', tone: Tone.critical);
    }
    _flow.currentState?.next();
  }

  Future<void> _import(VoidCallback start) async {
    start();
    await Future<void>.delayed(const Duration(milliseconds: 1000));
    for (final row in _new.reversed) {
      shop.addProduct(
        Product(
          id: shop.newId(),
          name: row.name,
          categoryId: row.category,
          price: row.price,
          cost: row.cost,
          stock: row.stock,
          barcode: shop.newBarcode(),
        ),
      );
    }
    for (final row in _updates) {
      final product = row.existing;
      if (product == null) continue;
      shop.updateProduct(product.copyWith(price: row.price, cost: row.cost));
    }
    for (final row in _matching) {
      final product = row.existing;
      if (product == null || !_settled.contains(row.name)) continue;
      shop.moveStock(product.id, row.stock - product.stock, 'تسوية استيراد');
    }
    shop.open(
      ImportResult(
        added: _new.length,
        updated: _updates.length,
        rejected: _rejected.length,
      ),
    );
    if (mounted) context.finish('/import/result', leaving: '/import');
  }

  @override
  Widget build(BuildContext context) => StepFlow(
    key: _flow,
    count: 7,
    initial: widget.step,
    barHeight: 5,
    steps: [
      _file(context),
      _sheet(),
      _mapping(),
      _preview(),
      _duplicates(),
      _balances(),
      _approve(),
    ],
  );

  FlowStep _file(BuildContext context) => FlowStep(
    title: 'استيراد المنتجات',
    number: 1,
    action: BusyButton(
      'اختيار ملف Excel',
      busy: 'جارٍ قراءة الملف…',
      onTap: _pick,
    ),
    children: [
      const Gap(8),
      const SummaryCard(SummaryData('استيراد محلي', 'Excel', 'ملفات XLSX')),
      const Gap(12),
      const InfoNote(
        'يمكنك استخدام ملفك الخاص وربط أعمدته، دون الالتزام بقالب واحد.',
        minHeight: 66,
      ),
      const Gap(12),
      AppButton.card(
        'تحميل القالب الاختياري',
        onTap: () => showLater(context, 'تحميل القالب'),
      ),
      const Gap(12),
      BusyButton(
        'اختيار ملف من الجهاز',
        busy: 'جارٍ قراءة الملف…',
        height: 48,
        onTap: _pick,
      ),
    ],
  );

  FlowStep _sheet() => FlowStep(
    title: 'اختيار ورقة البيانات',
    number: 2,
    action: NextStepButton('ربط الأعمدة', enabled: number('header') > 0),
    children: [
      const Gap(8),
      const ListRow(RowData('الملف', value: SampleFiles.excel), height: 54),
      const Gap(10),
      AppField.picker(
        label: 'ورقة البيانات',
        options: FieldOptions.sheets,
        controller: input('sheet'),
      ),
      const Gap(12),
      AppField(
        label: 'صف عناوين الأعمدة',
        controller: input('header'),
        number: true,
      ),
      const Gap(12),
      ListRow(
        RowData('عدد صفوف البيانات', value: '${sampleSheet.length}'),
        height: 54,
      ),
    ],
  );

  FlowStep _mapping() => FlowStep(
    title: 'ربط أعمدة Excel',
    number: 3,
    action: NextStepButton(
      'معاينة البيانات',
      enabled: _columns.every((c) => !c.$3 || text(c.$1) != _unmapped),
    ),
    children: [
      const Gap(8),
      const InfoNote('اربط أعمدة الملف بالحقول المطلوبة.', minHeight: 60),
      const Gap(12),
      for (final (field, _, required) in _columns) ...[
        AppField.picker(
          label: required ? '$field *' : field,
          options: [
            if (field == 'وحدة القياس') 'قطعة — قيمة افتراضية',
            ...FieldOptions.columns,
          ],
          controller: input(field),
        ),
        const Gap(12),
      ],
      const InfoNote(
        'تحفظ الباركودات كنص، بما فيها الأصفار في البداية.',
        minHeight: 66,
      ),
    ],
  );

  FlowStep _preview() => FlowStep(
    title: 'معاينة الاستيراد',
    number: 4,
    action: const NextStepButton('مراجعة التكرارات'),
    children: [
      const Gap(8),
      SummaryCard(
        SummaryData(
          'صفوف الملف',
          '${sampleSheet.length}',
          '${_new.length + _matching.length} صالحة · '
              '${_rejected.length} مرفوضة',
        ),
      ),
      const Gap(12),
      RowList(
        [
          for (final row in _matching)
            RowData(
              row.name,
              subtitle: 'تطابق مع منتج موجود',
              value: pounds(row.price),
            ),
          for (final row in _new)
            RowData(row.name, subtitle: 'صالح', value: pounds(row.price)),
          for (final row in _rejected)
            RowData(
              'الصف ${row.row}',
              subtitle: row.problem,
              value: 'مرفوض',
              tone: Tone.critical,
            ),
        ],
        height: 72,
        gap: 10,
      ),
      const Gap(10),
      const AppButton.card('عرض الصفوف المرفوضة', to: '/import/errors'),
    ],
  );

  FlowStep _duplicates() => FlowStep(
    title: 'معالجة التكرارات',
    number: 5,
    action: const NextStepButton('متابعة المراجعة'),
    children: [
      const Gap(8),
      SummaryCard(
        SummaryData(
          'منتجات متطابقة',
          '${_matching.length}',
          'وفق الباركود أو التطابق المحدد',
        ),
      ),
      const Gap(12),
      for (final row in _matching) ...[
        ListRow(
          RowData(row.name, subtitle: 'موجود في قاعدة البيانات'),
          height: 72,
        ),
        const Gap(10),
        const FieldLabel('الإجراء', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('تحديث البيانات'), Choice('تخطي')],
          gap: 8,
          selected: _skipped.contains(row.name) ? 1 : 0,
          onChanged: (index) => setState(
            () =>
                index == 1 ? _skipped.add(row.name) : _skipped.remove(row.name),
          ),
        ),
        const Gap(12),
        RowList(
          [
            RowData('سعر البيع الحالي', value: money(row.existing?.price ?? 0)),
            RowData('السعر المستورد', value: money(row.price)),
          ],
          height: 54,
          gap: 10,
        ),
        const Gap(10),
      ],
      const InfoNote(
        'تحديث بيانات المنتج لا يزيد المخزون تلقائياً.',
        minHeight: 66,
      ),
    ],
  );

  FlowStep _balances() => FlowStep(
    title: 'مراجعة أرصدة الاستيراد',
    number: 6,
    action: const NextStepButton('اعتماد الاختيار'),
    children: [
      const Gap(8),
      for (final row in _matching) ...[
        ListRow(
          RowData(
            row.name,
            subtitle: 'الرصيد الحالي',
            value: signed(row.existing?.stock ?? 0, plus: false),
          ),
          height: 72,
        ),
        const Gap(10),
        ListRow(
          RowData('الكمية المستوردة', value: money(row.stock)),
          height: 54,
        ),
        const Gap(10),
        const FieldLabel('معالجة الرصيد', line: 28),
        const Gap(6),
        ChoiceGroup(
          const [Choice('الإبقاء'), Choice('تسوية موثقة')],
          gap: 8,
          selected: _settled.contains(row.name) ? 1 : 0,
          onChanged: (index) => setState(
            () =>
                index == 1 ? _settled.add(row.name) : _settled.remove(row.name),
          ),
        ),
        const Gap(12),
      ],
      const InfoNote(
        'أي تعديل للرصيد يحتاج تأكيداً وحركة تسوية مستقلة.',
        minHeight: 66,
      ),
    ],
  );

  FlowStep _approve() => FlowStep(
    title: 'اعتماد الاستيراد',
    number: 7,
    action: BusyButton(
      'استيراد المنتجات',
      busy: 'جارٍ الاستيراد…',
      onTap: _import,
    ),
    children: [
      const Gap(8),
      RowList(
        [
          RowData('منتجات جديدة', value: '${_new.length}'),
          RowData('تحديث منتجات', value: '${_updates.length}'),
          RowData('صفوف مرفوضة', value: '${_rejected.length}'),
        ],
        height: 54,
        gap: 10,
      ),
      const Gap(10),
      const InfoNote(
        'يراجع الاستيراد قبل الاعتماد، ولا تتكرر الحركات عند إعادة الحفظ.',
        minHeight: 66,
      ),
    ],
  );
}

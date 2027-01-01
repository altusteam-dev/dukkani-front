import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/sample_files.dart';
import '../../../data/shop.dart';

/// استعادة البيانات: اختيار الملف (09.52) ثم مراجعة النسخة (09.53).
class RestoreFlow extends StatefulWidget {
  const RestoreFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<RestoreFlow> createState() => _RestoreFlowState();
}

class _RestoreFlowState extends State<RestoreFlow> {
  final _flow = GlobalKey<StepFlowState>();
  late Backup? _backup = shop.lastBackup;

  Future<void> _pick(VoidCallback start) async {
    final picked = await SampleFiles.pickBackup(context);
    if (picked == null) return;
    start();
    await Future<void>.delayed(SampleFiles.check);
    if (!mounted) return;
    if (picked.broken) return context.go('/backup/restore-failed');
    setState(() => _backup = picked.$1);
    _flow.currentState?.show(1);
  }

  @override
  Widget build(BuildContext context) => StepFlow(
    key: _flow,
    count: 2,
    initial: widget.step,
    barHeight: 5,
    steps: [
      FlowStep(
        title: 'استعادة البيانات',
        number: 1,
        action: BusyButton(
          'اختيار ملف النسخة',
          busy: 'جارٍ التحقق من الملف…',
          onTap: _pick,
        ),
        children: [
          const Gap(8),
          SummaryCard(
            const SummaryData(
              'استعادة نسخة احتياطية',
              'ملف محلي',
              'اختر نسخة دكاني من جهازك',
            ),
            icon: AppIcons.backup,
          ),
          const Gap(12),
          InfoNote(
            'الاستعادة تستبدل البيانات الحالية ولا تدمج السجلات.',
            tone: Tone.caution,
            minHeight: 64,
          ),
          const Gap(12),
          BusyButton(
            'استعراض الملفات',
            busy: 'جارٍ التحقق من الملف…',
            kind: AppButtonKind.card,
            height: 48,
            onTap: _pick,
          ),
          const Gap(12),
          InfoNote(
            'يتحقق التطبيق من سلامة الملف وتوافق إصدار البيانات قبل الاستعادة.',
            minHeight: 64,
          ),
        ],
      ),
      FlowStep(
        title: 'مراجعة النسخة',
        number: 2,
        action: AppButton(
          'تأكيد الاستعادة',
          enabled: _backup != null,
          onTap: () => context.go('/backup/restoring', arguments: _backup),
        ),
        children: [
          const Gap(8),
          SummaryCard(
            SummaryData('نتيجة التحقق', 'الملف صالح', _backup?.fileName),
            icon: AppIcons.backup,
            tone: Tone.positive,
          ),
          const Gap(12),
          RowList([
            if (_backup case final backup?) ...[
              RowData('اسم المحل', value: shop.shopNameIn(backup)),
              RowData('تاريخ النسخة', value: backup.time.numeric),
              RowData('حجم النسخة', value: backup.size),
            ],
            const RowData('توافق البيانات', value: 'متوافق'),
          ]),
          const Gap(8),
          InfoNote(
            'ستؤخذ نسخة من البيانات الحالية قبل الاستبدال. أكّد فقط إذا كنت تريد استعادة هذه النسخة.',
            tone: Tone.caution,
            minHeight: 86,
          ),
        ],
      ),
    ],
  );
}

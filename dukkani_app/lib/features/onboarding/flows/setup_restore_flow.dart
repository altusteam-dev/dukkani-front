import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/sample_files.dart';
import '../../../data/shop.dart';

/// استعادة محل سابق (90.11) ثم مراجعة النسخة (90.13)، خطوتان في شاشة واحدة.
class SetupRestoreFlow extends StatefulWidget {
  const SetupRestoreFlow({super.key, this.step = 0});

  /// Step to open on.
  final int step;

  @override
  State<SetupRestoreFlow> createState() => _SetupRestoreFlowState();
}

class _SetupRestoreFlowState extends State<SetupRestoreFlow> {
  final _flow = GlobalKey<StepFlowState>();
  late Backup? _backup = shop.lastBackup;

  Future<void> _pick(VoidCallback start) async {
    final picked = await SampleFiles.pickBackup(context);
    if (picked == null) return;
    start();
    await Future<void>.delayed(SampleFiles.check);
    if (!mounted) return;
    if (picked.broken) return context.go('/setup/unreadable-backup');
    setState(() => _backup = picked.$1);
    _flow.currentState?.show(1);
  }

  /// Comes back here to pick the copy once the licence is in.
  Future<void> _transfer() async {
    final imported = await Navigator.of(context)
        .pushNamed<Object?>('/setup/transfer-license');
    if (imported == true && mounted) {
      setState(() {});
      showNote(context, 'استُورد الترخيص. اختر الآن ملف النسخة');
    }
  }

  @override
  Widget build(BuildContext context) => StepFlow(
    key: _flow,
    count: 2,
    initial: widget.step,
    barHeight: 5,
    steps: [
      FlowStep(
        title: 'استعادة محل سابق',
        number: 1,
        action: Stacked([
          BusyButton(
            'اختيار ملف النسخة',
            busy: 'جارٍ التحقق من الملف…',
            onTap: _pick,
          ),
          const Gap(6),
          Builder(
            builder: (context) =>
                AppButton.card('نقل الترخيص', height: 52, onTap: _transfer),
          ),
        ]),
        children: const [
          Gap(12),
          InfoNote(
            'اختر نسخة احتياطية لاستعادة منتجات وفواتير وإعدادات محلك.',
            minHeight: 72,
          ),
          Gap(12),
          FieldLabel('الجهاز', line: 28),
          Gap(6),
          ChoiceGroup(
            [Choice('نفس الجهاز'), Choice('جهاز بديل')],
            gap: 8,
            height: 46,
          ),
          Gap(12),
          InfoNote(
            'لنقل محل مرخص إلى جهاز بديل، أكمل نقل الترخيص عند الحاجة.',
            tone: Tone.caution,
            minHeight: 72,
          ),
        ],
      ),
      FlowStep(
        title: 'مراجعة النسخة',
        number: 2,
        action: Stacked([
          AppButton(
            'تأكيد الاستعادة',
            enabled: _backup != null,
            onTap: () => context.go('/setup/restoring', arguments: _backup),
          ),
          const Gap(6),
          Builder(
            builder: (context) => AppButton.card(
              'اختيار ملف آخر',
              height: 52,
              onTap: StepFlow.of(context).previous,
            ),
          ),
        ]),
        children: [
          const Gap(12),
          const InfoNote('تم التحقق من الملف.', minHeight: 64),
          const Gap(12),
          RowList(
            [
              if (_backup case final backup?) ...[
                RowData('اسم المحل', value: shop.shopNameIn(backup)),
                RowData('تاريخ النسخة', value: backup.time.numeric),
                RowData('حجم الملف', value: backup.size),
              ],
              const RowData('توافق البيانات', value: 'متوافق'),
              RowData(
                'الترخيص',
                value: shop.licensed.value ? 'صالح' : 'تجريبي',
              ),
            ],
            height: 58,
            compact: true,
          ),
          const Gap(8),
          const InfoNote(
            'تستبدل الاستعادة البيانات الحالية بعد أخذ نسخة آمنة منها إن وجدت.',
            tone: Tone.caution,
            minHeight: 72,
          ),
        ],
      ),
    ],
  );
}

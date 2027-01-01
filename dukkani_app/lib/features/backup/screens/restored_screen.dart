import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تمت الاستعادة (09.55).
class RestoredScreen extends StatelessWidget {
  const RestoredScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تمت الاستعادة',
    action: AppButton('العودة إلى الرئيسية', onTap: context.goHome),
    children: [
      SummaryCard(
        const SummaryData(
          'استعادة البيانات',
          'نجحت العملية',
          'تم التحقق من البيانات المستعادة',
        ),
        icon: AppIcons.backup,
        tone: Tone.positive,
      ),
      const Gap(12),
      InfoNote(
        'تمت استعادة بيانات المحل. يبقى الترخيص مرتبطاً بالجهاز بصورة مستقلة.',
        minHeight: 86,
      ),
    ],
  );
}

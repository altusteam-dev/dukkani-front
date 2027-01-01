import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../shop/data/shop_store.dart';

/// اكتمل إعداد المحل (90.10).
class SetupDoneScreen extends StatelessWidget {
  const SetupDoneScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 94,
    action: AppButton('ابدأ باستخدام دكاني', onTap: context.goHome),
    children: [
      StateMessage(
        icon: AppIcons.check,
        title: 'محلك جاهز!',
        message: 'تم حفظ إعداداتك محلياً.',
        tone: Tone.positive,
      ),
      const Gap(20),
      RowList(
        [RowData('اسم المحل', value: shopStore.value.name)],
        height: 58,
        compact: true,
      ),
      const Gap(8),
      SummaryCard(const SummaryData('حالة الإعداد', 'جاهز للعمل')),
      const Gap(12),
      InfoNote(
        'يمكنك تعديل بيانات المحل وإعداداته في أي وقت من قسم المزيد.',
        minHeight: 72,
      ),
    ],
  );
}

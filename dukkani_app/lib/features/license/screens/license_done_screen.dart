import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تم تفعيل دكاني (10.20)، وأثناء الإعداد (90.66).
class LicenseDoneScreen extends StatelessWidget {
  const LicenseDoneScreen({super.key, this.duringSetup = false});

  /// Continues with the shop's details.
  final bool duringSetup;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تم تفعيل دكاني',
    gap: 40,
    action: duringSetup
        ? AppButton('متابعة إعداد المحل', to: '/setup/shop')
        : AppButton('متابعة الاستخدام', to: '/license/active'),
    children: [
      ResultIcon(AppIcons.check),
      const Gap(16),
      Text(
        'تم تفعيل التطبيق',
        textAlign: TextAlign.center,
        style: AppText.black(23, line: 46, color: context.colors.textPrimary),
      ),
      SizedBox(
        height: 30,
        child: Center(
          child: BodyText('الترخيص صالح لهذا الجهاز', size: 13, center: true),
        ),
      ),
      const Gap(14),
      RowList(
        const [
          RowData('نوع الترخيص', value: 'دائم'),
          RowData('حالة التحقق', value: 'صالح'),
        ],
        height: 54,
        gap: 10,
      ),
      const Gap(10),
      InfoNote('أصبحت جميع العمليات التجارية متاحة.', minHeight: 60),
    ],
  );
}

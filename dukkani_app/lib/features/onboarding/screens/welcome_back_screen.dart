import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../shop/data/shop_store.dart';

/// أهلاً بعودتك! (90.15).
class WelcomeBackScreen extends StatelessWidget {
  const WelcomeBackScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    gap: 143,
    action: AppButton('الدخول إلى دكاني', onTap: context.goHome),
    children: [
      StateMessage(
        icon: AppIcons.check,
        title: 'أهلاً بعودتك!',
        message: 'تمت استعادة بيانات ${shopStore.value.name} والتحقق منها.',
        tone: Tone.positive,
      ),
    ],
  );
}

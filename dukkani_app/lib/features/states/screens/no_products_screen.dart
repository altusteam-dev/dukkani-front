import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// لا توجد منتجات بعد (90.18).
class NoProductsScreen extends StatelessWidget {
  const NoProductsScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'المنتجات',
    titleSize: 26,
    gap: 95,
    action: AppButton('إضافة منتج', to: '/products/add'),
    children: [
      StateMessage(
        icon: AppIcons.box,
        title: 'لا توجد منتجات بعد',
        message: 'أضف أول منتج أو استورد قائمة Excel.',
      ),
    ],
  );
}

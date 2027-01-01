import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';

/// تحميل القائمة (90.27).
class LoadingListScreen extends StatelessWidget {
  const LoadingListScreen({super.key});

  static const _rows = 7;

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'المنتجات',
    titleSize: 26,
    children: [
      for (var i = 0; i < _rows; i++) ...[const _SkeletonRow(), const Gap(10)],
    ],
  );
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    Widget bar(double width, double height, [Color? color]) => Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: color ?? colors.neutral,
        borderRadius: BorderRadius.circular(height > 40 ? 10 : 6),
      ),
    );
    return Container(
      height: 68,
      padding: const EdgeInsetsDirectional.only(start: 16, end: 12),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          bar(44, 44),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [bar(156, 12), const Gap(12), bar(98, 8)],
            ),
          ),
          bar(54, 18, colors.page),
        ],
      ),
    );
  }
}

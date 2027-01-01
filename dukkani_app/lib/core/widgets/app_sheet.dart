import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_colors.dart';
import '../theme/app_layout.dart';
import '../theme/app_text.dart';
import 'app_button.dart';
import 'app_icon.dart';

/// Content of a bottom sheet. Shown through a sheet route.
///
/// With [icon] it becomes a centred message, as in confirmations.
class AppSheet extends StatelessWidget {
  const AppSheet({
    super.key,
    required this.title,
    this.children = const [],
    this.icon,
    this.tone = Tone.neutral,
    this.message,
    this.action,
    this.titleSize = 24,
    this.gap = 16,
    this.titleIcon,
    this.minHeight = 0,
    this.bottomGap = 10,
  });

  final String title;
  final List<Widget> children;
  final AppIcons? icon;
  final Tone tone;
  final String? message;

  /// Stays fixed under the scrolling content.
  final Widget? action;
  final double titleSize;

  /// Space between the header and the content.
  final double gap;

  /// Height in the design. Longer content makes the sheet taller.
  final double minHeight;

  /// Space under the last item, above the system bar.
  final double bottomGap;

  /// Small icon before the title.
  final AppIcons? titleIcon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final icon = this.icon;
    final toneColors = colors.tone(tone);
    return ColoredBox(
      color: colors.page,
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 16),
        child: Padding(
          padding: EdgeInsets.only(
            left: AppLayout.pageMargin,
            right: AppLayout.pageMargin,
            bottom: bottomGap + MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: math.max(0, minHeight - 28 - bottomGap),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 11),
                      Center(
                        child: Container(
                          width: 42,
                          height: 4,
                          decoration: BoxDecoration(
                            color: colors.sheetHandle,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      if (icon != null) ...[
                        const SizedBox(height: 16),
                        Center(
                          child: Container(
                            width: 56,
                            height: 56,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: toneColors.background,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: AppIcon(
                              icon,
                              size: 28,
                              color: toneColors.text,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: AppText.black(
                            23,
                            line: 48,
                            color: colors.textPrimary,
                          ),
                        ),
                      ] else ...[
                        const SizedBox(height: 13),
                        Row(
                          spacing: 12,
                          children: [
                            if (titleIcon != null)
                              AppIcon(titleIcon!, size: 24, color: colors.icon),
                            Expanded(
                              child: Text(
                                title,
                                style: AppText.black(
                                  titleSize,
                                  line: 44,
                                  color: colors.textPrimary,
                                ),
                              ),
                            ),
                            AppIconButton(
                              AppIcons.close,
                              label: 'إغلاق',
                              onTap: context.back,
                            ),
                          ],
                        ),
                      ],
                      if (message != null) ...[
                        SizedBox(height: icon == null ? 8 : 2),
                        Container(
                          constraints: BoxConstraints(
                            minHeight: icon == null ? 0 : 94,
                          ),
                          alignment: icon == null
                              ? AlignmentDirectional.centerStart
                              : Alignment.center,
                          child: Text(
                            message!,
                            textAlign: icon == null
                                ? TextAlign.start
                                : TextAlign.center,
                            style: AppText.regular(
                              14,
                              line: 24,
                              color: colors.textMuted,
                            ),
                          ),
                        ),
                      ],
                      SizedBox(height: gap),
                      if (children.isNotEmpty)
                        Flexible(
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: children,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                if (action != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: action,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Route that shows a sheet over the current screen.
class AppSheetRoute<T> extends ModalBottomSheetRoute<T> {
  /// [colors] is unused; the sheet follows the live theme.
  AppSheetRoute({
    required super.builder,
    required super.settings,
    AppColors? colors,
  }) : super(
         isScrollControlled: true,
         useSafeArea: true,
         backgroundColor: Colors.transparent,
         modalBarrierColor: const Color(0x59000000),
         constraints: const BoxConstraints(maxWidth: AppLayout.maxContentWidth),
         clipBehavior: Clip.antiAlias,
         shape: const RoundedRectangleBorder(
           borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
         ),
       );
}

/// Shows a sheet that returns a value. [name] identifies its route.
Future<T?> showAppSheet<T>(
  BuildContext context,
  String name,
  WidgetBuilder builder,
) => Navigator.of(context).push(
  AppSheetRoute<T>(
    settings: RouteSettings(name: name),
    builder: builder,
  ),
);

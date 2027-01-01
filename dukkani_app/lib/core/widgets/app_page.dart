import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_colors.dart';
import '../theme/app_layout.dart';
import '../theme/app_text.dart';
import 'app_bottom_nav.dart';
import 'app_button.dart';
import 'app_icon.dart';

/// Screen background, safe area, content width and system bar colours.
/// Every screen starts from this or from [AppPage].
class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.bottom,
    this.tab,
    this.background,
  });

  final Widget body;

  /// Stays fixed under the body.
  final Widget? bottom;

  /// Shows the main navigation bar with this tab active.
  final AppTab? tab;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final iconBrightness = isDark ? Brightness.light : Brightness.dark;
    final tab = this.tab;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: iconBrightness,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: iconBrightness,
      ),
      child: Scaffold(
        backgroundColor: background ?? context.colors.page,
        extendBody: true,
        bottomNavigationBar: tab == null
            ? null
            : AppBottomNav(current: tab, onSelected: context.openTab),
        body: SafeArea(
          bottom: false,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppLayout.maxContentWidth,
              ),
              child: Column(
                children: [
                  const SizedBox(height: 8),
                  Expanded(child: body),
                  ?bottom,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Header with a back button, scrolling content and a fixed action.
class AppPage extends StatelessWidget {
  const AppPage({
    super.key,
    this.title,
    required this.children,
    this.action,
    this.trailing,
    this.leading,
    this.showBack = true,
    this.titleSize = 27,
    this.gap = 16,
    this.centered = false,
  });

  /// Without it the page has no header.
  final String? title;
  final List<Widget> children;

  /// Buttons fixed at the bottom.
  final Widget? action;

  /// Sits at the far end of the header.
  final Widget? trailing;

  /// Replaces the back button.
  final Widget? leading;
  final bool showBack;
  final double titleSize;

  /// Space between the header and the content.
  final double gap;

  /// Smaller title in the middle of the header.
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final hasAction = action != null;
    return AppScaffold(
      body: Column(
        children: [
          if (title != null)
            ScreenHeader(
              title!,
              trailing: trailing,
              leading: leading,
              showBack: showBack,
              size: titleSize,
              centered: centered,
            ),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                AppLayout.pageMargin,
                gap,
                AppLayout.pageMargin,
                hasAction ? 12 : 24 + MediaQuery.viewPaddingOf(context).bottom,
              ),
              children: [
                // Builds everything at once, so fields keep their text.
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: hasAction ? ActionArea(child: action!) : null,
    );
  }
}

class ScreenHeader extends StatelessWidget {
  const ScreenHeader(
    this.title, {
    super.key,
    this.trailing,
    this.leading,
    this.showBack = true,
    this.size = 27,
    this.centered = false,
  });

  final String title;
  final Widget? trailing;
  final Widget? leading;
  final bool showBack;
  final double size;
  final bool centered;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: AppLayout.pageMargin),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (leading != null || showBack) ...[
          leading ??
              AppIconButton(AppIcons.back, label: 'رجوع', onTap: context.back),
          const SizedBox(width: 15),
        ],
        Expanded(
          child: Semantics(
            container: true,
            header: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: centered
                  ? Alignment.center
                  : AlignmentDirectional.centerStart,
              child: Text(
                title,
                style: (centered ? AppText.bold : AppText.black)(
                  centered ? 23 : size,
                  line: 48,
                  color: context.colors.textPrimary,
                ),
              ),
            ),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 12),
          trailing!,
        ] else if (centered)
          const SizedBox(width: 59),
      ],
    ),
  );
}

/// Bottom area that holds the main action above the system bar.
class ActionArea extends StatelessWidget {
  const ActionArea({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(
      AppLayout.pageMargin,
      13,
      AppLayout.pageMargin,
      10 + MediaQuery.viewPaddingOf(context).bottom,
    ),
    child: SizedBox(width: double.infinity, child: child),
  );
}

/// Large title of a main tab, with an optional button at the far end.
class TabHeader extends StatelessWidget {
  const TabHeader(this.title, {super.key, this.action, this.size = 32});

  final String title;
  final Widget? action;
  final double size;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Semantics(
          header: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              title,
              style: AppText.black(
                size,
                line: 54,
                color: context.colors.textPrimary,
              ),
            ),
          ),
        ),
      ),
      if (action != null) ...[const SizedBox(width: 12), action!],
    ],
  );
}

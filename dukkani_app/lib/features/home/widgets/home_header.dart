import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../core/widgets/app_icon.dart';
import '../../../core/widgets/tap_surface.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.dateLabel,
    required this.hasUnread,
    required this.onNotifications,
  });

  final String dateLabel;
  final bool hasUnread;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            container: true,
            header: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Text(
                'الرئيسية',
                style: AppText.black(32, line: 54, color: colors.textPrimary),
              ),
            ),
          ),
        ),
        // The design sets the tiles 1px above the title's centre.
        Padding(
          padding: const EdgeInsets.only(bottom: 2),
          child: Row(
            children: [
              _NotificationsButton(
                hasUnread: hasUnread,
                onTap: onNotifications,
              ),
              _DatePill(label: dateLabel),
            ],
          ),
        ),
      ],
    );
  }
}

/// 30px tile inside a 48px touch target; the extra space doubles as the gap
/// to the date.
class _NotificationsButton extends StatelessWidget {
  const _NotificationsButton({required this.hasUnread, required this.onTap});

  final bool hasUnread;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      container: true,
      button: true,
      label: hasUnread ? 'الإشعارات، يوجد غير مقروء' : 'الإشعارات',
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            // Only the tile itself lights up.
            child: TapSurface(
              color: colors.card,
              radius: 10,
              onTap: onTap,
              child: SizedBox.square(
                dimension: 30,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AppIcon(AppIcons.bell, size: 15.2, color: colors.icon),
                    if (hasUnread)
                      Positioned(
                        left: 22,
                        top: 2,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: colors.unread,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DatePill extends StatelessWidget {
  const _DatePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      constraints: const BoxConstraints(minHeight: 30),
      padding: const EdgeInsetsDirectional.only(start: 6.5, end: 8),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10.5,
        children: [
          AppIcon(AppIcons.calendar, size: 15, color: colors.icon),
          Text(
            label,
            style: AppText.regular(11, line: 14, color: colors.textSecondary),
          ),
        ],
      ),
    );
  }
}

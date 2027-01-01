import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../shop/data/shop_store.dart';
import '../../../core/app_version.dart';

/// المزيد (09.03).
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  static const _shopLinks = [
    _MoreLink(
      AppIcons.wallet,
      'الصندوق والأرصدة',
      'الأرصدة والحركات المالية',
      '/cash',
    ),
    _MoreLink(
      AppIcons.expenses,
      'المصروفات',
      'مصروفات المحل والشخصية',
      '/expenses',
    ),
    _MoreLink(
      AppIcons.inventory,
      'الجرد',
      'جرد الصندوق والمنتجات',
      '/inventory',
    ),
    _MoreLink(
      AppIcons.reports,
      'التقارير والإحصائيات',
      'أداء المحل والربحية',
      '/reports',
    ),
  ];

  static const _appLinks = [
    _MoreLink(
      AppIcons.backup,
      'النسخ الاحتياطي والاستعادة',
      'حفظ بيانات المحل واستعادتها',
      '/backup',
    ),
    _MoreLink(
      AppIcons.settings,
      'الإعدادات',
      'تخصيص التطبيق والدعم',
      '/settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AppScaffold(
      tab: AppTab.more,
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          AppLayout.pageMargin,
          0,
          AppLayout.pageMargin,
          AppBottomNav.height + AppBottomNav.bottomGap(context) + 24,
        ),
        children: [
          Text(
            'المـزيـد',
            style: AppText.black(32, line: 48, color: colors.textPrimary),
          ),
          const Gap(16),
          const _ShopCard(),
          const Gap(16),
          const SectionTitle('إدارة المحـل', line: 30, bold: true),
          const Gap(6),
          _MenuCard(_shopLinks, tile: colors.softTile),
          const Gap(14),
          const SectionTitle('التطبيق والبيانات', line: 30, bold: true),
          const Gap(6),
          _MenuCard(_appLinks, tile: colors.neutral),
          const Gap(18),
          InkWell(
            onTap: () => context.go('/settings/about'),
            borderRadius: BorderRadius.circular(14),
            child: Column(
              children: [
                Text(
                  'دكّـاني',
                  style: AppText.black(29, line: 43, color: colors.textPrimary),
                ),
                Text(
                  'الإصدار $appVersion',
                  style: AppText.regular(11, line: 23, color: colors.textHint),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MoreLink {
  const _MoreLink(this.icon, this.title, this.subtitle, this.to);

  final AppIcons icon;
  final String title;
  final String subtitle;
  final String to;
}

class _ShopCard extends StatelessWidget {
  const _ShopCard();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return TapSurface(
      color: colors.summary,
      radius: 20,
      onTap: () => context.go('/shop'),
      child: Container(
        constraints: const BoxConstraints(minHeight: 84),
        padding: const EdgeInsetsDirectional.only(start: 16, end: 15),
        child: Row(
          children: [
            IconTile(
              AppIcons.store,
              size: 56,
              iconSize: 30,
              radius: 16,
              color: colors.summaryTile,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ValueListenableBuilder(
                    valueListenable: shopStore,
                    builder: (context, shop, _) => Text(
                      shop.name,
                      style: AppText.bold(
                        20,
                        line: 34,
                        color: colors.onSummary,
                      ),
                    ),
                  ),
                  Text(
                    'بيانات المحل',
                    style: AppText.regular(
                      13,
                      line: 23,
                      color: colors.onSummary,
                    ),
                  ),
                ],
              ),
            ),
            AppIcon(AppIcons.chevronLeft, size: 20, color: colors.icon),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard(this.links, {required this.tile});

  final List<_MoreLink> links;
  final Color tile;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Material(
      color: colors.card,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(18),
      child: Column(
        children: [
          for (final (i, link) in links.indexed) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: 68,
                endIndent: 14,
                color: colors.divider,
              ),
            InkWell(
              onTap: () => context.go(link.to),
              child: Container(
                constraints: const BoxConstraints(minHeight: 64),
                padding: const EdgeInsets.symmetric(horizontal: 14),
                child: Row(
                  children: [
                    IconTile(link.icon, iconSize: 22, color: tile),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            link.title,
                            style: AppText.medium(
                              16,
                              line: 29,
                              color: colors.textPrimary,
                            ),
                          ),
                          Text(
                            link.subtitle,
                            style: AppText.regular(
                              11,
                              line: 23,
                              color: colors.textHint,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AppIcon(AppIcons.chevronLeft, size: 18, color: colors.icon),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

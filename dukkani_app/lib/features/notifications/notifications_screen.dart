import 'package:material_ui/material_ui.dart';

import '../../core/remembered.dart';
import '../../core/widgets/kit.dart';
import '../../data/shop.dart';
import 'data/unread_store.dart';

/// 01.02 | الإشعارات، ودون إشعارات (90.20). Each row comes from the state of
/// the shop and from the notification settings.
class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static List<RowData> _items(Shop shop) {
    final out = shop.outProducts.length;
    final low = shop.lowProducts.length - out;
    final expiring = shop.expiringBatches.length;
    // A copy made by hand since the failure settles it.
    final backupFailed = shop.backups.value
        .takeWhile((b) => b.automatic)
        .any((b) => b.failed);
    return [
      if (out > 0 && recall('notify.out', true))
        RowData(
          'منتجات نافدة',
          subtitle: 'مخزون',
          value: '$out',
          to: '/stock/out',
        ),
      if (low > 0 && recall('notify.low', true))
        RowData(
          'منتجات منخفضة المخزون',
          subtitle: 'مخزون',
          value: '$low',
          to: '/stock/low',
        ),
      if (expiring > 0 && recall('notify.expiry', true))
        RowData(
          'دفعات قريبة الانتهاء',
          subtitle: 'صلاحية',
          value: '$expiring',
          to: '/stock/expiry',
        ),
      if (recall('rate.failed', true) && !shop.rate.value.manual)
        const RowData(
          'تعذر تحديث سعر الصرف',
          subtitle: 'آخر سعر صالح محفوظ',
          to: '/states/rate-update-failed',
        ),
      if (backupFailed && recall('notify.backup', true))
        const RowData(
          'فشل النسخ الاحتياطي',
          subtitle: 'راجع مساحة التخزين',
          to: '/backup/failed',
        ),
      if (!shop.licensed.value)
        const RowData(
          'الترخيص التجريبي',
          subtitle: 'متبقية',
          value: '4 أيام',
          to: '/license',
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final items = _items(context.shop);
    return AppPage(
      title: 'الإشعارات',
      gap: items.isEmpty ? 95 : 16,
      children: items.isEmpty
          ? const [
              StateMessage(
                icon: AppIcons.bellLine,
                title: 'لا توجد إشعارات',
                message: 'ستظهر تنبيهات المحل المهمة هنا.',
              ),
            ]
          : [
              RowList(items, height: 72, gap: 10),
              const Gap(10),
              AppButton.card(
                'تحديد الكل كمقروء',
                onTap: () {
                  unreadNotifications.value = false;
                  context.back();
                },
              ),
            ],
    );
  }
}

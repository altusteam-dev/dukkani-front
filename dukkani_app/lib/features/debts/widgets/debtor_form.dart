import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// Fields shared by adding and editing a debtor.
class DebtorForm extends StatefulWidget {
  const DebtorForm({
    super.key,
    required this.title,
    required this.icon,
    required this.saveLabel,
    required this.onSave,
    this.debtor,
  });

  final String title;
  final AppIcons icon;
  final String saveLabel;
  final ValueChanged<DebtorData> onSave;

  /// The one being changed. A new one has an opening balance too.
  final DebtorData? debtor;

  @override
  State<DebtorForm> createState() => _DebtorFormState();
}

class _DebtorFormState extends State<DebtorForm> with Inputs {
  void _save() {
    final old = widget.debtor;
    final opening = number('opening');
    widget.onSave(
      DebtorData(
        id: old?.id ?? shop.newId(),
        name: text('name'),
        phone: text('phone'),
        address: text('address'),
        notes: text('notes'),
        archived: old?.archived ?? false,
        ledger:
            old?.ledger ??
            [if (opening > 0) LedgerEntry(LedgerKind.opening, opening, now())],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final debtor = widget.debtor;
    final name = input('name', debtor?.name);
    final taken = shop.debtorNamed(name.text.trim());
    return AppPage(
      title: widget.title,
      centered: true,
      action: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppButton(
            widget.saveLabel,
            icon: AppIcons.check,
            height: 54,
            enabled: has('name') && (taken == null || taken.id == debtor?.id),
            onTap: _save,
          ),
          const Gap(4),
          BodyText(
            taken == null || taken.id == debtor?.id
                ? '* الاسم الكامل حقل إلزامي'
                : 'يوجد مدين بهذا الاسم',
            size: 11,
            line: 20,
            center: true,
          ),
        ],
      ),
      children: [
        Center(
          child: IconTile(
            widget.icon,
            size: 68,
            iconSize: 36,
            radius: 34,
            color: colors.softTile,
          ),
        ),
        const Gap(18),
        AppField(
          label: 'الاسم الكامل',
          required: true,
          controller: name,
          hint: 'أدخل اسم المدين',
          leading: AppIcons.user,
          bordered: true,
        ),
        const Gap(12),
        AppField(
          label: 'رقم الهاتف',
          controller: input('phone', debtor?.phone),
          hint: '09XX XXX XXX',
          leading: AppIcons.phone,
          ltr: true,
          number: true,
          bordered: true,
        ),
        const Gap(12),
        AppField(
          label: 'العنوان',
          controller: input('address', debtor?.address),
          hint: 'أدخل العنوان',
          leading: AppIcons.location,
          bordered: true,
        ),
        const Gap(12),
        if (debtor == null) ...[
          AppField(
            label: 'الرصيد الافتتاحي',
            hint: '0.00',
            number: true,
            controller: input('opening'),
            leading: AppIcons.wallet,
            bordered: true,
            trailing: Text(
              'ل.س',
              style: AppText.medium(13, line: 24, color: colors.textHint),
            ),
          ),
          const Gap(3),
          Row(
            spacing: 6,
            children: [
              AppIcon(AppIcons.info, size: 14, color: colors.textHint),
              const Expanded(
                child: BodyText(
                  'الديون السابقة غير المسجلة في التطبيق',
                  size: 11,
                  line: 28,
                ),
              ),
            ],
          ),
          const Gap(10),
        ],
        AppField(
          label: 'الملاحظات',
          controller: input('notes', debtor?.notes),
          hint: 'أضف ملاحظاتك هنا...',
          leading: AppIcons.note,
          height: 86,
          topAligned: true,
          bordered: true,
        ),
      ],
    );
  }
}

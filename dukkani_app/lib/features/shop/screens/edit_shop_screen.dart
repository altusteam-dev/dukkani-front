import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../data/shop_store.dart';

/// تعديل بيانات المحل (09.06).
class EditShopScreen extends StatefulWidget {
  const EditShopScreen({super.key});

  @override
  State<EditShopScreen> createState() => _EditShopScreenState();
}

class _EditShopScreenState extends State<EditShopScreen> {
  final _saved = shopStore.value;
  late var _shop = _saved;

  void _save() {
    shopStore.value = _shop.copyWith(
      // The name is required, so an empty one keeps the last.
      name: _shop.name.trim().isEmpty ? _saved.name : _shop.name.trim(),
      owner: _shop.owner.trim(),
      phone: _shop.phone.trim(),
      address: _shop.address.trim(),
    );
    showNote(context, 'حُفظت بيانات المحل');
    context.go('/shop');
  }

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'تعديل بيانات المحل',
    action: AppButton('حفظ التعديلات', onTap: _save),
    children: [
      AppField(
        label: 'اسم المحل *',
        value: _saved.name,
        onChanged: (text) => _shop = _shop.copyWith(name: text),
      ),
      const Gap(12),
      AppField(
        label: 'اسم المالك',
        value: _saved.owner,
        onChanged: (text) => _shop = _shop.copyWith(owner: text),
      ),
      const Gap(12),
      AppField(
        label: 'رقم الهاتف',
        value: _saved.phone,
        onChanged: (text) => _shop = _shop.copyWith(phone: text),
      ),
      const Gap(12),
      AppField(
        label: 'العنوان',
        value: _saved.address,
        height: 86,
        onChanged: (text) => _shop = _shop.copyWith(address: text),
      ),
      const Gap(12),
      const InfoNote('اسم المحل هو الحقل الإلزامي.', minHeight: 64),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../widgets/photo_sheet.dart';

/// خيارات تعديل الصورة (04.06). Opens over the add and the edit form.
class PhotoOptionsSheet extends StatelessWidget {
  const PhotoOptionsSheet({super.key});

  @override
  Widget build(BuildContext context) => const PhotoSheet(
    title: 'تعديل الصورة',
    cameraLabel: 'التقاط صورة جديدة',
    removable: true,
  );
}

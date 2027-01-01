import 'package:material_ui/material_ui.dart';

import '../widgets/photo_sheet.dart';

/// اختيار مصدر الصورة (04.01).
class PhotoSourceSheet extends StatelessWidget {
  const PhotoSourceSheet({super.key});

  @override
  Widget build(BuildContext context) =>
      const PhotoSheet(title: 'إضافة صورة المنتج', cameraLabel: 'التقاط صورة');
}

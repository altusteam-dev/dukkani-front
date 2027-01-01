import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../demo/unit_of_measure_demo.dart';

/// وحدة القياس (90.90).
class UnitOfMeasureScreen extends StatelessWidget {
  const UnitOfMeasureScreen({super.key});

  @override
  Widget build(BuildContext context) => AppPage(
    title: 'وحدة القياس',
    action: AppButton('اعتماد الوحدة', onTap: context.back),
    children: [
      FieldLabel('نوع المنتج', line: 28),
      const Gap(6),
      ChoiceView(
        const ['عددي', 'وزن', 'حجم'],
        columns: 3,
        gap: 8,
        // The unit that suits the kind comes first.
        builder: (index) => RowList(
          [
            UnitOfMeasureDemo.rows[index],
            for (final row in UnitOfMeasureDemo.rows)
              if (row != UnitOfMeasureDemo.rows[index]) row,
          ],
          height: 72,
          gap: 10,
          onPick: (row) => Navigator.of(context).pop<Object?>(row.title),
        ),
      ),
      const Gap(10),
      InfoNote(
        'تخزن الكميات وفق الوحدة الأساسية، وتعرض بوحدات ملائمة للبيع.',
        minHeight: 66,
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../core/widgets/kit.dart';
import '../../../data/shop.dart';

/// تصدير التقرير (08.14). Opens with the name of a report.
class ExportReportScreen extends StatefulWidget {
  const ExportReportScreen({super.key});

  @override
  State<ExportReportScreen> createState() => _ExportReportScreenState();
}

class _ExportReportScreenState extends State<ExportReportScreen> with Inputs {
  /// The name in the list for the title of a report's page.
  static String _listed(Object? title) => FieldOptions.reports.firstWhere(
    (name) => title is String && title.endsWith(name),
    orElse: () => switch (title) {
      'تقرير الديون' => 'الديون والتسديدات',
      'تقرير المرتجعات' => 'المرتجعات والاستبدال',
      'تقرير السيولة' => 'السيولة والأرصدة',
      'تقرير الجرد' => 'تقارير الجرد والتسويات',
      _ => FieldOptions.reports.first,
    },
  );

  @override
  Widget build(BuildContext context) {
    final period = shop.period.label;
    return AppPage(
      title: 'تصدير التقرير',
      action: AppButton(
        'إنشاء الملف',
        onTap: () => showLater(context, 'إنشاء الملف'),
      ),
      children: [
        AppField.picker(
          label: 'التقرير',
          options: FieldOptions.reports,
          controller: input(
            'report',
            _listed(ModalRoute.of(context)?.settings.arguments),
          ),
        ),
        const Gap(12),
        AppField.picker(
          label: 'الفترة',
          options: [
            if (!Period.names.contains(period)) period,
            ...Period.names,
          ],
          controller: input('period', period),
        ),
        const Gap(12),
        const FieldLabel('صيغة الملف', line: 28),
        const Gap(6),
        const ChoiceGroup([Choice('PDF'), Choice('Excel')]),
        const Gap(12),
        const InfoNote(
          'يتضمن الملف اسم المحل والفترة والقيم والعملات. يمكن حفظه أو مشاركته من الهاتف.',
          minHeight: 86,
        ),
      ],
    );
  }
}

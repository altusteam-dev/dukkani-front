import 'package:flutter/widgets.dart';

import '../core/widgets/kit.dart';
import 'shop.dart';

/// Stands in for the phone's file picker: a list of sample files. Each kind
/// has one broken file, to see what happens then.
abstract final class SampleFiles {
  static const brokenBackup = 'ملف تالف.dkn';
  static const license = 'dukkani-license.lic';
  static const brokenLicense = 'ترخيص جهاز آخر.lic';
  static const excel = 'products.xlsx';
  static const brokenExcel = 'ملف فارغ.xlsx';

  /// How long checking a file takes.
  static const check = Duration(milliseconds: 1000);

  /// The copy that was picked, null when nothing was, and `broken` for the
  /// file that can't be read.
  static Future<(Backup?, {bool broken})?> pickBackup(
    BuildContext context,
  ) async {
    final backups = {
      for (final backup in shop.backups.value)
        if (!backup.failed) '${backup.fileName} · ${backup.label}': backup,
    };
    final name = await showChoices(
      context,
      title: 'اختيار ملف النسخة',
      options: [...backups.keys, brokenBackup],
      selected: null,
    );
    if (name == null) return null;
    return (backups[name], broken: name == brokenBackup);
  }

  static Future<String?> pick(
    BuildContext context,
    String title,
    List<String> files,
  ) => showChoices(context, title: title, options: files, selected: null);
}

import 'package:flutter/widgets.dart';

import '../../data/sample_files.dart';
import '../../data/shop.dart';

/// Code that the team makes a licence for. A sample until the real one is read
/// from the phone.
const requestCode = 'DK-DEMO-82F4-A19C';
const transferCode = 'DK-DEMO-74B9-C02A';

/// Picks a licence file and checks it. Null when nothing was picked.
Future<bool?> importLicense(BuildContext context, VoidCallback start) async {
  final file = await SampleFiles.pick(context, 'اختيار ملف الترخيص', const [
    SampleFiles.license,
    SampleFiles.brokenLicense,
  ]);
  if (file == null) return null;
  start();
  await Future<void>.delayed(SampleFiles.check);
  final valid = file == SampleFiles.license;
  if (valid) shop.licensed.value = true;
  return valid;
}

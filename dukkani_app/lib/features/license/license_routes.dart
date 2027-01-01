import 'package:flutter/widgets.dart';

import 'screens/activation_failed_screen.dart';
import 'screens/activation_request_screen.dart';
import 'screens/active_license_screen.dart';
import 'screens/license_done_screen.dart';
import 'screens/license_screen.dart';
import 'screens/transfer_license_screen.dart';
import 'screens/trial_ended_screen.dart';

final Map<String, WidgetBuilder> licenseRoutes = {
  '/license': (_) => const LicenseScreen(),
  '/license/request': (_) => const ActivationRequestScreen(),
  '/license/active': (_) => const ActiveLicenseScreen(),
  '/license/trial-ended': (_) => const TrialEndedScreen(),
  '/license/failed': (_) => const ActivationFailedScreen(),
  '/license/transfer': (_) => const TransferLicenseScreen(),
  '/license/done': (_) => const LicenseDoneScreen(),
};

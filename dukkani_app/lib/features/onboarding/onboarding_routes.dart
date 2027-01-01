import 'package:flutter/widgets.dart';

import '../license/screens/activation_request_screen.dart';
import '../license/screens/license_done_screen.dart';
import 'flows/setup_flow.dart';
import 'flows/setup_restore_flow.dart';
import 'screens/incomplete_restore_screen.dart';
import 'screens/resume_setup_screen.dart';
import 'screens/setup_done_screen.dart';
import 'screens/setup_restoring_screen.dart';
import 'screens/setup_transfer_license_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/unreadable_backup_screen.dart';
import 'screens/welcome_back_screen.dart';
import 'screens/welcome_screen.dart';

final Map<String, WidgetBuilder> onboardingRoutes = {
  '/setup/splash': (_) => const SplashScreen(),
  '/setup': (_) => const WelcomeScreen(),
  '/setup/activate': (_) => const ActivationRequestScreen(duringSetup: true),
  '/setup/activated': (_) => const LicenseDoneScreen(duringSetup: true),
  '/setup/shop': (_) => const SetupFlow(),
  '/setup/shop-error': (_) => const SetupFlow(showError: true),
  '/setup/shop-filled': (_) => const SetupFlow(filled: true),
  '/setup/sale': (_) => const SetupFlow(step: 1, filled: true),
  '/setup/sale-auto-rate': (_) =>
      const SetupFlow(step: 1, filled: true, dollars: true),
  '/setup/sale-manual-rate': (_) =>
      const SetupFlow(step: 1, filled: true, dollars: true, manualRate: true),
  '/setup/resume': (_) => const ResumeSetupScreen(),
  '/setup/done': (_) => const SetupDoneScreen(),
  '/setup/restore': (_) => const SetupRestoreFlow(),
  '/setup/transfer-license': (_) => const SetupTransferLicenseScreen(),
  '/setup/restore-review': (_) => const SetupRestoreFlow(step: 1),
  '/setup/restoring': (_) => const SetupRestoringScreen(),
  '/setup/welcome-back': (_) => const WelcomeBackScreen(),
  '/setup/unreadable-backup': (_) => const UnreadableBackupScreen(),
  '/setup/incomplete-restore': (_) => const IncompleteRestoreScreen(),
};

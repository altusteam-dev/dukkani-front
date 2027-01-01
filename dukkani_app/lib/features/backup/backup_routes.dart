import 'package:flutter/widgets.dart';

import 'flows/restore_flow.dart';
import 'screens/automatic_backup_screen.dart';
import 'screens/backup_details_screen.dart';
import 'screens/backup_done_screen.dart';
import 'screens/backup_failed_screen.dart';
import 'screens/backup_log_screen.dart';
import 'screens/backup_screen.dart';
import 'screens/create_backup_screen.dart';
import 'screens/restore_failed_screen.dart';
import 'screens/restored_screen.dart';
import 'screens/restoring_screen.dart';

final Map<String, WidgetBuilder> backupRoutes = {
  '/backup': (_) => const BackupScreen(),
  '/backup/done': (_) => const BackupDoneScreen(),
  '/backup/log': (_) => const BackupLogScreen(),
  '/backup/automatic': (_) => const AutomaticBackupScreen(),
  '/backup/restore': (_) => const RestoreFlow(),
  '/backup/restore-review': (_) => const RestoreFlow(step: 1),
  '/backup/restoring': (_) => const RestoringScreen(),
  '/backup/restored': (_) => const RestoredScreen(),
  '/backup/failed': (_) => const BackupFailedScreen(),
  '/backup/restore-failed': (_) => const RestoreFailedScreen(),
  '/backup/create': (_) => const CreateBackupScreen(),
  '/backup/details': (_) => const BackupDetailsScreen(),
};

import 'package:flutter/widgets.dart';

import 'screens/camera_permission_screen.dart';
import 'screens/camera_settings_screen.dart';
import 'screens/camera_unavailable_screen.dart';
import 'screens/confirm_approve_sheet.dart';
import 'screens/confirm_cancel_sheet.dart';
import 'screens/confirm_delete_sheet.dart';
import 'screens/disabled_save_screen.dart';
import 'screens/loading_list_screen.dart';
import 'screens/no_invoices_screen.dart';
import 'screens/no_matches_screen.dart';
import 'screens/no_notifications_screen.dart';
import 'screens/no_products_screen.dart';
import 'screens/no_results_screen.dart';
import 'screens/operation_failed_screen.dart';
import 'screens/rate_update_failed_screen.dart';
import 'screens/saved_screen.dart';
import 'screens/saving_screen.dart';
import 'screens/still_saving_sheet.dart';
import 'screens/storage_full_screen.dart';
import 'screens/trial_ended_notice_sheet.dart';
import 'screens/trial_reminder_screen.dart';
import 'screens/unsaved_changes_sheet.dart';

final Map<String, WidgetBuilder> statesRoutes = {
  '/states/no-products': (_) => const NoProductsScreen(),
  '/states/no-invoices': (_) => const NoInvoicesScreen(),
  '/states/no-notifications': (_) => const NoNotificationsScreen(),
  '/states/no-results': (_) => const NoResultsScreen(),
  '/states/no-matches': (_) => const NoMatchesScreen(),
  '/states/saving': (_) => const SavingScreen(),
  '/states/failed': (_) => const OperationFailedScreen(),
  '/states/storage-full': (_) => const StorageFullScreen(),
  '/states/rate-update-failed': (_) => const RateUpdateFailedScreen(),
  '/states/loading': (_) => const LoadingListScreen(),
  '/states/saved': (_) => const SavedScreen(),
  '/states/disabled-save': (_) => const DisabledSaveScreen(),
  '/states/camera-permission': (_) => const CameraPermissionScreen(),
  '/states/camera-unavailable': (_) => const CameraUnavailableScreen(),
  '/states/camera-settings': (_) => const CameraSettingsScreen(),
  '/states/trial-reminder': (_) => const TrialReminderScreen(),
};

final Map<String, WidgetBuilder> statesSheets = {
  '/states/unsaved-changes': (_) => const UnsavedChangesSheet(),
  '/states/still-saving': (_) => const StillSavingSheet(),
  '/states/confirm-delete': (_) => const ConfirmDeleteSheet(),
  '/states/confirm-cancel': (_) => const ConfirmCancelSheet(),
  '/states/confirm-approve': (_) => const ConfirmApproveSheet(),
  '/states/trial-ended': (_) => const TrialEndedNoticeSheet(),
};

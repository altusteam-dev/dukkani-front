import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_text.dart';

/// Short message at the bottom that leaves by itself, in the colours of the
/// one on the scan screen.
void showNote(BuildContext context, String text, {Tone tone = Tone.positive}) =>
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          elevation: 0,
          duration: const Duration(milliseconds: 2200),
          backgroundColor: context.colors.tone(tone).background,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          // Above the button that most screens have at the bottom.
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 84),
          content: Text(
            text,
            textAlign: TextAlign.center,
            style: AppText.medium(
              14,
              line: 22,
              color: context.colors.tone(tone).text,
            ),
          ),
        ),
      );

/// Told by buttons that need the phone itself, such as sharing a file.
void showLater(BuildContext context, String what) =>
    showNote(context, '$what: تعمل بعد ربط التطبيق', tone: Tone.caution);

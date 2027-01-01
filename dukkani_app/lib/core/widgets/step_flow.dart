import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_layout.dart';
import 'app_button.dart';
import 'app_cards.dart';
import 'app_form.dart';
import 'app_page.dart';

/// One step of a [StepFlow].
class FlowStep {
  const FlowStep({
    required this.title,
    required this.number,
    this.action,
    required this.children,
  });

  final String title;

  /// Place on the progress bar, from 1. Two steps may share one.
  final int number;

  /// Buttons fixed at the bottom, such as [NextStepButton].
  final Widget? action;
  final List<Widget> children;
}

/// An operation in steps on a single screen. The header and the progress bar
/// stay in place while the steps slide; going back returns to the step before,
/// and what was entered is kept.
class StepFlow extends StatefulWidget {
  const StepFlow({
    super.key,
    required this.steps,
    required this.count,
    this.initial = 0,
    this.barHeight = 4,
  });

  final List<FlowStep> steps;

  /// Parts of the progress bar.
  final int count;

  /// Step to open on.
  final int initial;
  final double barHeight;

  static StepFlowState of(BuildContext context) =>
      context.findAncestorStateOfType<StepFlowState>()!;

  @override
  State<StepFlow> createState() => StepFlowState();
}

class StepFlowState extends State<StepFlow> {
  static const _duration = Duration(milliseconds: 280);

  late int _current = widget.initial;
  late final _pages = PageController(initialPage: widget.initial);

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _show(int index) {
    if (index < 0 || index >= widget.steps.length) return;
    FocusScope.of(context).unfocus();
    setState(() => _current = index);
    _pages.animateToPage(
      index,
      duration: _duration,
      curve: Curves.easeOutCubic,
    );
  }

  void show(int index) => _show(index);

  void next() => _show(_current + 1);

  void previous() => _show(_current - 1);

  @override
  Widget build(BuildContext context) {
    final step = widget.steps[_current];
    return PopScope(
      canPop: _current == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) previous();
      },
      child: AppScaffold(
        body: Column(
          children: [
            ScreenHeader(step.title, size: 26),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppLayout.pageMargin,
                4,
                AppLayout.pageMargin,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  BodyText(
                    'الخطوة ${step.number} من ${widget.count}',
                    size: 12,
                    line: 24,
                  ),
                  const Gap(8),
                  StepBar(
                    count: widget.count,
                    current: step.number,
                    height: widget.barHeight,
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _pages,
                // Steps move with their buttons, so none is skipped.
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (final step in widget.steps) _StepContent(step.children),
                ],
              ),
            ),
          ],
        ),
        bottom: step.action == null
            ? null
            : ActionArea(
                child: AnimatedSize(
                  duration: _duration,
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.bottomCenter,
                  child: KeyedSubtree(
                    key: ValueKey(_current),
                    child: step.action!,
                  ),
                ),
              ),
      ),
    );
  }
}

class _StepContent extends StatefulWidget {
  const _StepContent(this.children);

  final List<Widget> children;

  @override
  State<_StepContent> createState() => _StepContentState();
}

/// Stays alive, so fields and choices survive moving between the steps.
class _StepContentState extends State<_StepContent>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView(
      primary: false,
      padding: const EdgeInsets.fromLTRB(
        AppLayout.pageMargin,
        8,
        AppLayout.pageMargin,
        12,
      ),
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: widget.children,
        ),
      ],
    );
  }
}

/// Moves a [StepFlow] to its next step.
class NextStepButton extends StatelessWidget {
  const NextStepButton(
    this.label, {
    super.key,
    this.height = 52,
    this.enabled = true,
  }) : _card = false;

  /// White, for a second way on inside the step.
  const NextStepButton.card(this.label, {super.key, this.height = 48})
    : _card = true,
      enabled = true;

  final bool enabled;

  final String label;
  final double height;
  final bool _card;

  @override
  Widget build(BuildContext context) => AppButton(
    label,
    kind: _card ? AppButtonKind.card : AppButtonKind.primary,
    height: height,
    enabled: enabled,
    onTap: () => StepFlow.of(context).next(),
  );
}

/// Ends a [StepFlow]: opens [to] in place of every screen under [leaving], so
/// going back does not return into the finished steps.
class FinishFlowButton extends StatelessWidget {
  const FinishFlowButton(
    this.label, {
    super.key,
    required this.to,
    required this.leaving,
    this.enabled = true,
    this.onFinish,
  });

  final bool enabled;

  /// Saves the operation before the screen changes.
  final VoidCallback? onFinish;

  final String label;
  final String to;
  final String leaving;

  @override
  Widget build(BuildContext context) => AppButton(
    label,
    enabled: enabled,
    onTap: () {
      onFinish?.call();
      context.finish(to, leaving: leaving);
    },
  );
}

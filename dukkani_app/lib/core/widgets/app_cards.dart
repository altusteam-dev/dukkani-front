import 'package:material_ui/material_ui.dart';

import '../navigation/app_navigation.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';
import 'tap_surface.dart';

class Gap extends StatelessWidget {
  const Gap(this.size, {super.key});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(dimension: size);
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(
    this.text, {
    super.key,
    this.size = 19,
    this.line = 32,
    this.bold = false,
    this.trailing,
  });

  final String text;
  final double size;
  final double line;

  /// Bold instead of the heavier default.
  final bool bold;
  final String? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(
        child: Semantics(
          header: true,
          child: Text(
            text,
            style: (bold ? AppText.bold : AppText.black)(
              size,
              line: line,
              color: context.colors.textPrimary,
            ),
          ),
        ),
      ),
      if (trailing != null)
        Text(
          trailing!,
          style: AppText.regular(
            12,
            line: line,
            color: context.colors.textHint,
          ),
        ),
    ],
  );
}

/// Supporting paragraph.
class BodyText extends StatelessWidget {
  const BodyText(
    this.text, {
    super.key,
    this.size = 13,
    this.line = 22,
    this.muted = true,
    this.center = false,
    this.tone,
  });

  final String text;
  final double size;
  final double line;
  final bool muted;
  final bool center;
  final Tone? tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tone = this.tone;
    return Text(
      text,
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: AppText.regular(
        size,
        line: line,
        color: tone != null
            ? colors.tone(tone).text
            : muted
            ? colors.textMuted
            : colors.textPrimary,
      ),
    );
  }
}

/// Demo or real content of a [SummaryCard].
class SummaryData {
  const SummaryData(this.title, this.value, [this.caption]);

  final String title;
  final String value;
  final String? caption;
}

/// Large card with the main figure of a screen.
class SummaryCard extends StatelessWidget {
  const SummaryCard(
    this.data, {
    super.key,
    this.icon,
    this.tone = Tone.neutral,
    this.badge,
    this.large = false,
  });

  final SummaryData data;
  final AppIcons? icon;

  /// [Tone.neutral] gives the yellow card.
  final Tone tone;
  final String? badge;

  /// Taller version used on invoices.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final icon = this.icon;
    final plain = tone == Tone.neutral;
    final toned = colors.tone(tone);
    final text = plain ? colors.onSummary : toned.text;
    final header = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          data.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppText.regular(14, line: 27, color: text),
        ),
        SizedBox(height: large || data.caption == null ? 4 : 0),
        FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            data.value,
            style: AppText.bold(
              large ? 32 : 30,
              line: large ? 50 : 48,
              color: plain ? colors.summaryValue : toned.text,
            ),
          ),
        ),
      ],
    );
    return Container(
      constraints: BoxConstraints(minHeight: large ? 140 : 110),
      padding: const EdgeInsets.fromLTRB(16, 9, 16, 11),
      decoration: BoxDecoration(
        color: plain ? colors.summary : toned.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 12,
            children: [
              Expanded(child: header),
              if (badge != null)
                Container(
                  constraints: const BoxConstraints(
                    minWidth: 100,
                    minHeight: 30,
                  ),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.card,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    badge!,
                    style: AppText.medium(
                      12,
                      line: 18,
                      color: colors.textPrimary,
                    ),
                  ),
                ),
              if (icon != null)
                Container(
                  width: 42,
                  height: 42,
                  margin: const EdgeInsets.only(top: 8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.summaryIcon,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: AppIcon(icon, size: 22, color: colors.icon),
                ),
            ],
          ),
          if (data.caption != null) ...[
            SizedBox(height: large ? 14 : 5),
            Text(
              data.caption!,
              style: AppText.regular(
                12,
                line: 25,
                color: plain ? colors.textSecondary : text,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Tinted note with a short explanation.
class InfoNote extends StatelessWidget {
  const InfoNote(
    this.text, {
    super.key,
    this.tone = Tone.neutral,
    this.size = 13,
    this.minHeight = 0,
  });

  final String text;
  final Tone tone;
  final double size;
  final double minHeight;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors.tone(tone);
    return Container(
      constraints: BoxConstraints(minHeight: minHeight),
      alignment: AlignmentDirectional.centerStart,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        style: AppText.regular(size, line: 22, color: colors.text),
      ),
    );
  }
}

/// Content of a [ListRow].
class RowData {
  const RowData(
    this.title, {
    this.subtitle,
    this.value,
    this.tone = Tone.neutral,
    this.to,
    this.back = false,
    this.onTap,
  });

  /// Runs instead of opening [to].
  final VoidCallback? onTap;
  final String title;
  final String? subtitle;
  final String? value;

  /// Colour of [value].
  final Tone tone;
  final String? to;

  /// Closes the screen, for lists that pick a value.
  final bool back;
}

/// White row: a title with a value, or a link with an arrow.
class ListRow extends StatelessWidget {
  const ListRow(
    this.data, {
    super.key,
    this.height = 52,
    this.strong = false,
    this.compact = false,
    this.selected = false,
    this.onTap,
  });

  final RowData data;
  final double height;

  /// Bold value and larger subtitle, for invoice lines.
  final bool strong;

  /// Smaller title and value.
  final bool compact;

  /// Yellow outline around the chosen row.
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = data.to;
    final value = data.value;
    final subtitle = data.subtitle;
    final tap =
        onTap ??
        data.onTap ??
        (data.back
            ? context.back
            : path == null
            ? null
            : () => context.go(path));
    final content = ConstrainedBox(
      constraints: BoxConstraints(minHeight: height),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 14, end: 12),
        child: Row(
          spacing: 8,
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data.title,
                    style: AppText.medium(
                      compact ? 14 : 15,
                      line: 27,
                      color: colors.textPrimary,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle,
                      style: AppText.regular(
                        strong ? 12 : 11,
                        line: height >= 66 ? 32 : 22,
                        color: colors.textMuted,
                      ),
                    ),
                ],
              ),
            ),
            if (value != null)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 160),
                child: Text(
                  value,
                  textAlign: TextAlign.end,
                  style: (strong ? AppText.bold : AppText.medium)(
                    compact ? 14 : 16,
                    line: 24,
                    color: data.tone == Tone.neutral
                        ? colors.textPrimary
                        : colors.tone(data.tone).text,
                  ),
                ),
              )
            else
              AppIcon(AppIcons.chevronLeft, size: 18, color: colors.icon),
          ],
        ),
      ),
    );
    if (tap == null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: colors.card,
          borderRadius: BorderRadius.circular(14),
        ),
        child: content,
      );
    }
    return TapSurface(
      color: colors.card,
      radius: 14,
      borderColor: selected ? colors.brand : null,
      onTap: tap,
      child: content,
    );
  }
}

/// Column of [ListRow]s.
class RowList extends StatelessWidget {
  const RowList(
    this.rows, {
    super.key,
    this.height = 52,
    this.gap = 8,
    this.strong = false,
    this.compact = false,
    this.onPick,
  });

  final List<RowData> rows;

  /// Runs instead of what each row opens.
  final ValueChanged<RowData>? onPick;
  final double height;
  final double gap;
  final bool strong;
  final bool compact;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: gap,
    children: [
      for (final row in rows)
        ListRow(
          row,
          height: height,
          strong: strong,
          compact: compact,
          onTap: onPick == null ? null : () => onPick!(row),
        ),
    ],
  );
}

/// White card with label and value lines split by dividers.
class DetailsCard extends StatelessWidget {
  const DetailsCard(this.rows, {super.key, this.height = 40});

  final List<RowData> rows;

  /// Height of each line.
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          for (final (i, row) in rows.indexed)
            Container(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 1, bottom: 6),
              decoration: BoxDecoration(
                border: i == rows.length - 1
                    ? null
                    : Border(bottom: BorderSide(color: colors.border)),
              ),
              child: Row(
                spacing: 8,
                children: [
                  Expanded(
                    child: Text(
                      row.title,
                      style: AppText.regular(
                        13,
                        line: height - 6,
                        color: colors.textMuted,
                      ),
                    ),
                  ),
                  Text(
                    row.value ?? '',
                    style: AppText.medium(
                      14,
                      line: height - 6,
                      color: row.tone == Tone.neutral
                          ? colors.textPrimary
                          : colors.tone(row.tone).text,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Period or date box that opens a picker screen.
class PeriodField extends StatelessWidget {
  const PeriodField(this.label, {super.key, this.to});

  final String label;
  final String? to;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = to;
    return TapSurface(
      color: colors.card,
      radius: 13,
      onTap: path == null ? () {} : () => context.go(path),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 18, end: 12),
        child: Row(
          spacing: 11,
          children: [
            AppIcon(AppIcons.calendarLine, size: 20, color: colors.icon),
            Expanded(
              child: Text(
                label,
                style: AppText.medium(14, line: 44, color: colors.textPrimary),
              ),
            ),
            AppIcon(AppIcons.down, size: 20, color: colors.icon),
          ],
        ),
      ),
    );
  }
}

/// Large tinted icon above a result message.
class ResultIcon extends StatelessWidget {
  const ResultIcon(
    this.icon, {
    super.key,
    this.tone = Tone.positive,
    this.size = 90,
    this.square = false,
  });

  final AppIcons icon;
  final Tone tone;
  final double size;
  final bool square;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final toned = tone == Tone.neutral
        ? BadgeColors(background: colors.brandSoft, text: colors.onSelected)
        : colors.tone(tone);
    return Center(
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: toned.background,
          borderRadius: BorderRadius.circular(square ? size * .26 : size / 2),
        ),
        child: AppIcon(icon, size: size / 2, color: toned.text),
      ),
    );
  }
}

/// Centred illustration with a title and an explanation, for results, empty
/// lists and errors.
class StateMessage extends StatelessWidget {
  const StateMessage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.tone = Tone.neutral,
  });

  final AppIcons icon;
  final String title;
  final String message;

  /// [Tone.neutral] gives a yellow illustration.
  final Tone tone;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      children: [
        ResultIcon(icon, tone: tone, size: 108, square: true),
        const SizedBox(height: 26),
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppText.black(24, line: 48, color: colors.textPrimary),
        ),
        const SizedBox(height: 6),
        Container(
          constraints: const BoxConstraints(minHeight: 94),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: AppText.regular(14, line: 24, color: colors.textMuted),
          ),
        ),
      ],
    );
  }
}

/// Total shown above the main action.
class TotalRow extends StatelessWidget {
  const TotalRow(this.label, this.value, {super.key});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final color = context.colors.textPrimary;
    return Row(
      spacing: 12,
      children: [
        Expanded(
          child: Text(label, style: AppText.medium(14, line: 22, color: color)),
        ),
        Text(value, style: AppText.bold(25, line: 46, color: color)),
      ],
    );
  }
}

/// Large choice with an icon and an explanation.
class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.to,
  });

  final AppIcons icon;
  final String title;
  final String subtitle;
  final String? to;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final path = to;
    return TapSurface(
      color: colors.card,
      radius: 16,
      onTap: path == null ? () {} : () => context.go(path),
      child: Container(
        constraints: const BoxConstraints(minHeight: 86),
        padding: const EdgeInsetsDirectional.only(start: 16, end: 14),
        child: Row(
          children: [
            AppIcon(icon, size: 24, color: colors.icon),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppText.medium(
                      17,
                      line: 30,
                      color: colors.textPrimary,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: AppText.regular(
                      12,
                      line: 32,
                      color: colors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
            AppIcon(AppIcons.chevronLeft, size: 20, color: colors.icon),
          ],
        ),
      ),
    );
  }
}

/// One bar of a [BarChartCard]. [share] runs from 0 to 1.
class ChartBar {
  const ChartBar(this.label, this.share);

  final String label;
  final double share;
}

/// Small bar chart. The last bar is the current one.
class BarChartCard extends StatelessWidget {
  const BarChartCard(this.title, this.bars, {super.key});

  final String title;
  final List<ChartBar> bars;

  static const _height = 120.0;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(
        color: colors.card,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: AppText.medium(15, line: 30, color: colors.textPrimary),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: _height + 1,
            child: Stack(
              children: [
                for (var i = 0; i < 4; i++)
                  Positioned(
                    top: i * _height / 3,
                    left: 0,
                    right: 0,
                    child: Container(height: 1, color: colors.border),
                  ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  textDirection: TextDirection.ltr,
                  children: [
                    for (final (i, bar) in bars.indexed)
                      Expanded(
                        child: FractionallySizedBox(
                          widthFactor: .62,
                          child: Container(
                            height: _height * bar.share,
                            decoration: BoxDecoration(
                              color: i == bars.length - 1
                                  ? colors.brand
                                  : colors.chartBar,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Row(
            textDirection: TextDirection.ltr,
            children: [
              for (final bar in bars)
                Expanded(
                  child: Text(
                    bar.label,
                    maxLines: 1,
                    textAlign: TextAlign.center,
                    style: AppText.regular(
                      10,
                      line: 22,
                      color: colors.textMuted,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Thin progress line of a running operation. [value] runs from 0 to 1.
class ProgressLine extends StatelessWidget {
  const ProgressLine(this.value, {super.key});

  final double value;

  @override
  Widget build(BuildContext context) => LinearProgressIndicator(
    value: value,
    minHeight: 10,
    color: context.colors.brand,
    backgroundColor: context.colors.neutral,
    borderRadius: BorderRadius.circular(5),
  );
}

/// Two widgets side by side in equal halves.
class Halves extends StatelessWidget {
  const Halves(this.first, this.second, {super.key, this.gap = 8});

  final Widget first;
  final Widget second;
  final double gap;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: gap,
    children: [
      Expanded(child: first),
      Expanded(child: second),
    ],
  );
}

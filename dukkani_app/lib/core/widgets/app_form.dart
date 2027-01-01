import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../dates.dart';
import '../navigation/app_navigation.dart';
import '../remembered.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import 'app_icon.dart';
import 'app_sheet.dart';
import 'tap_surface.dart';

class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key, this.line = 25, this.size = 14});

  final String text;
  final double line;
  final double size;

  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppText.medium(size, line: line, color: context.colors.textPrimary),
  );
}

/// Input box. Plain by default; [AppField.picker] opens a path, a list of
/// choices or a date.
class AppField extends StatefulWidget {
  const AppField({
    super.key,
    this.label,
    this.value,
    this.hint,
    this.height = 50,
    this.leading,
    this.trailing,
    this.ltr = false,
    this.number = false,
    this.dense = false,
    this.bordered = false,
    this.required = false,
    this.topAligned = false,
    this.outline,
    this.controller,
    this.onChanged,
    this.keep,
  }) : to = null,
       options = null,
       picks = false,
       onTap = null,
       onPicked = null,
       isDate = false,
       isPicker = false;

  const AppField.picker({
    super.key,
    this.label,
    this.value,
    this.hint,
    this.to,
    this.options,
    this.picks = false,
    this.isDate = false,
    this.height = 50,
    this.dense = false,
    this.bordered = false,
    this.leading,
    this.onTap,
    this.onPicked,
    this.controller,
    this.keep,
  }) : trailing = null,
       required = false,
       topAligned = false,
       outline = null,
       ltr = false,
       number = false,
       onChanged = null,
       isPicker = true;

  final String? label;
  final String? value;
  final String? hint;

  /// Holds the text instead of the field, when something else reads it.
  final TextEditingController? controller;

  /// Name to remember the value under, for settings.
  final String? keep;
  final double height;

  /// Icon at the start of the box.
  final AppIcons? leading;

  /// Widget at the end of the box.
  final Widget? trailing;
  final bool ltr;
  final bool number;

  /// Smaller label and value, for sheets and paired fields.
  final bool dense;

  /// Draws the outline in light mode too.
  final bool bordered;

  /// Starts a tall box at its top instead of its middle.
  final bool topAligned;

  /// Stands out from other fields, for example after an error.
  final BorderSide? outline;

  /// Red star next to the label.
  final bool required;
  final String? to;

  /// Values to choose from, shown in a sheet.
  final List<String>? options;

  /// The screen at [to] closes with the chosen value.
  final bool picks;

  /// Runs instead of opening [to].
  final VoidCallback? onTap;

  /// Called with the option chosen from [options] or [to].
  final ValueChanged<String>? onPicked;
  final bool isDate;
  final bool isPicker;
  final ValueChanged<String>? onChanged;

  @override
  State<AppField> createState() => _AppFieldState();
}

class _AppFieldState extends State<AppField> {
  late final _controller =
      widget.controller ??
      TextEditingController(text: recall(widget.keep, widget.value ?? ''));

  bool get _multiline => widget.height > 64;

  @override
  void didUpdateWidget(AppField old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value && widget.controller == null) {
      _controller.text = widget.value ?? '';
    }
  }

  @override
  void dispose() {
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  void _picked(String value) {
    _controller.text = value;
    remember(widget.keep, value);
    widget.onPicked?.call(value);
  }

  Future<void> _pick() async {
    final onTap = widget.onTap;
    if (onTap != null) return onTap();
    final path = widget.to;
    if (path != null && !widget.picks) return context.go(path);
    final options = widget.options;
    if (path != null || options != null) {
      final chosen = path != null
          ? await Navigator.of(context)
                .pushNamed<Object?>(path, arguments: pickValue)
          : await showChoices(
              context,
              title: (widget.label ?? '').replaceAll('*', '').trim(),
              options: options!,
              selected: _controller.text,
            );
      if (chosen is! String || !mounted) return;
      return _picked(chosen);
    }
    if (!widget.isDate) return;
    final today = now();
    final date = await showDatePicker(
      context: context,
      initialDate: dateIn(_controller.text) ?? today,
      firstDate: DateTime(today.year - 5),
      lastDate: DateTime(today.year + 10),
    );
    if (date == null || !mounted) return;
    _picked(date.numeric);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final label = widget.label;
    final line = _multiline ? 24.0 : 40.0;
    final leading = widget.leading;
    final box = Material(
      color: colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        side:
            widget.outline ??
            BorderSide(
              color: widget.bordered ? colors.fieldBorder : colors.searchBorder,
            ),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Container(
        constraints: BoxConstraints(minHeight: widget.height),
        padding: EdgeInsets.symmetric(
          horizontal: 14,
          vertical: widget.topAligned ? 12 : 0,
        ),
        alignment: _multiline ? null : AlignmentDirectional.centerStart,
        child: Row(
          crossAxisAlignment: widget.topAligned
              ? CrossAxisAlignment.start
              : CrossAxisAlignment.center,
          spacing: 10,
          children: [
            if (leading != null) AppIcon(leading, size: 20, color: colors.icon),
            Expanded(
              child: TextField(
                controller: _controller,
                readOnly: widget.isPicker,
                onTap: widget.isPicker ? _pick : null,
                onChanged: (text) {
                  remember(widget.keep, text);
                  widget.onChanged?.call(text);
                },
                minLines: _multiline && widget.topAligned ? 3 : 1,
                maxLines: _multiline ? 3 : 1,
                keyboardType: widget.number
                    ? const TextInputType.numberWithOptions(decimal: true)
                    : null,
                inputFormatters: [
                  if (widget.number)
                    FilteringTextInputFormatter.allow(RegExp('[0-9٠-٩.,٫]')),
                ],
                textDirection: widget.ltr ? TextDirection.ltr : null,
                style: AppText.regular(
                  widget.dense ? 14 : 15,
                  line: line,
                  color: colors.textPrimary,
                ),
                cursorColor: colors.textPrimary,
                cursorHeight: AppText.cursor(widget.dense ? 14 : 15),
                decoration: InputDecoration.collapsed(
                  hintText: widget.hint,
                  hintTextDirection: widget.ltr ? TextDirection.ltr : null,
                  hintStyle: AppText.regular(
                    widget.dense ? 14 : 15,
                    line: line,
                    color: colors.textMuted,
                  ),
                ),
              ),
            ),
            if (widget.isPicker)
              GestureDetector(
                onTap: _pick,
                child: AppIcon(
                  widget.isDate ? AppIcons.calendarLine : AppIcons.down,
                  size: 20,
                  color: colors.icon,
                ),
              ),
            ?widget.trailing,
          ],
        ),
      ),
    );
    if (label == null) return box;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          spacing: 4,
          children: [
            if (widget.required)
              Text(
                '*',
                style: AppText.bold(14, line: 23, color: colors.danger.text),
              ),
            Expanded(
              child: FieldLabel(
                label,
                size: widget.dense ? 13 : 14,
                line: widget.dense ? 23 : 25,
              ),
            ),
          ],
        ),
        SizedBox(height: widget.dense ? 4 : 5),
        MergeSemantics(
          child: Semantics(label: label, child: box),
        ),
      ],
    );
  }
}

/// Sheet with one choice under another. Returns the chosen one.
Future<String?> showChoices(
  BuildContext context, {
  required String title,
  required List<String> options,
  String? selected,
}) => showAppSheet<String>(
  context,
  'choices',
  (context) => AppSheet(
    title: title,
    children: [
      for (final option in options) ...[
        ChoiceOption(
          option,
          selected: option == selected,
          height: 48,
          onTap: () => Navigator.of(context).pop(option),
        ),
        const SizedBox(height: 10),
      ],
    ],
  ),
);

/// Search box.
class SearchField extends StatelessWidget {
  const SearchField(
    this.hint, {
    super.key,
    this.scanTo,
    this.to,
    this.radius = 14,
    this.height = 48,
    this.accentScan = false,
    this.bordered = false,
    this.filterTo,
    this.controller,
    this.onChanged,
    this.onScan,
    this.onFilter,
    this.onTap,
    this.filtered = false,
  });

  final String hint;

  /// Shows a barcode button that opens this path.
  final String? scanTo;

  /// Opens a search screen instead of typing here.
  final String? to;
  final double radius;
  final double height;

  /// Yellow barcode button.
  final bool accentScan;
  final bool bordered;

  /// Shows a filter button that opens this path.
  final String? filterTo;

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  /// Runs instead of opening [scanTo] or [filterTo].
  final VoidCallback? onScan;
  final VoidCallback? onFilter;

  /// Runs instead of typing here.
  final VoidCallback? onTap;

  /// Marks the filter button while a filter is on.
  final bool filtered;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final scanTo = this.scanTo;
    final onScan =
        this.onScan ?? (scanTo == null ? null : () => context.go(scanTo));
    final to = this.to;
    final filterTo = this.filterTo;
    final onFilter =
        this.onFilter ?? (filterTo == null ? null : () => context.go(filterTo));
    return Material(
      color: colors.card,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: bordered ? colors.fieldBorder : colors.searchBorder,
        ),
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: 15,
          end: onScan == null && onFilter == null ? 14 : 6,
        ),
        child: Row(
          spacing: 10,
          children: [
            AppIcon(AppIcons.search, size: 20, color: colors.icon),
            Expanded(
              child: TextField(
                controller: controller,
                onChanged: onChanged,
                textInputAction: TextInputAction.search,
                readOnly: to != null || onTap != null,
                onTap: onTap ?? (to == null ? null : () => context.go(to)),
                style: AppText.regular(
                  13,
                  line: height,
                  color: colors.textPrimary,
                ),
                cursorColor: colors.textPrimary,
                cursorHeight: AppText.cursor(13),
                decoration: InputDecoration.collapsed(
                  hintText: hint,
                  hintStyle: AppText.regular(
                    13,
                    line: height,
                    color: colors.textMuted,
                  ),
                ),
              ),
            ),
            if (onScan != null)
              _SearchButton(
                AppIcons.scan,
                label: 'مسح الباركود',
                onTap: onScan,
                color: accentScan ? colors.brandSoft : colors.page,
              ),
            if (onFilter != null)
              _SearchButton(
                AppIcons.filter,
                label: 'تصفية',
                onTap: onFilter,
                color: filtered ? colors.brandSoft : colors.page,
              ),
          ],
        ),
      ),
    );
  }
}

class _SearchButton extends StatelessWidget {
  const _SearchButton(
    this.icon, {
    required this.label,
    required this.onTap,
    required this.color,
  });

  final AppIcons icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: label,
    child: TapSurface(
      color: color,
      radius: 11,
      onTap: onTap,
      child: SizedBox(
        width: 42,
        height: 38,
        child: Center(
          child: AppIcon(icon, size: 22, color: context.colors.icon),
        ),
      ),
    ),
  );
}

/// One choice in a [ChoiceGroup]. With [to] it opens a screen above this one
/// instead of being selected.
class Choice {
  const Choice(this.label, {this.to});

  final String label;
  final String? to;
}

/// Single selection laid out in equal columns.
class ChoiceGroup extends StatefulWidget {
  const ChoiceGroup(
    this.choices, {
    super.key,
    this.selected = 0,
    this.columns = 2,
    this.gap = 6,
    this.height = 44,
    this.onChanged,
    this.keep,
  });

  /// Name to remember the chosen index under, for settings.
  final String? keep;
  final List<Choice> choices;

  /// Index of the chosen item, or -1 for none.
  final int selected;
  final int columns;
  final double gap;
  final double height;
  final ValueChanged<int>? onChanged;

  @override
  State<ChoiceGroup> createState() => _ChoiceGroupState();
}

class _ChoiceGroupState extends State<ChoiceGroup> {
  late int _selected = recall(widget.keep, widget.selected);

  @override
  void didUpdateWidget(ChoiceGroup old) {
    super.didUpdateWidget(old);
    if (old.selected != widget.selected) _selected = widget.selected;
  }

  void _select(int index) {
    final path = widget.choices[index].to;
    if (path != null) return context.go(path);
    setState(() => _selected = index);
    remember(widget.keep, index);
    widget.onChanged?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    final columns = widget.columns;
    final count = widget.choices.length;
    return Column(
      spacing: widget.gap,
      children: [
        for (var start = 0; start < count; start += columns)
          Row(
            spacing: widget.gap,
            children: [
              for (var i = start; i < start + columns; i++)
                Expanded(
                  child: i < count
                      ? ChoiceOption(
                          widget.choices[i].label,
                          selected: i == _selected,
                          height: widget.height,
                          onTap: () => _select(i),
                        )
                      : const SizedBox.shrink(),
                ),
            ],
          ),
      ],
    );
  }
}

class ChoiceOption extends StatelessWidget {
  const ChoiceOption(
    this.label, {
    super.key,
    required this.selected,
    required this.onTap,
    this.height = 44,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      selected: selected,
      child: TapSurface(
        color: selected ? colors.selected : colors.card,
        borderColor: selected ? colors.brand : null,
        radius: 14,
        onTap: onTap,
        child: Container(
          constraints: BoxConstraints(minHeight: height),
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: AppText.medium(
                15,
                line: 22,
                color: selected ? colors.onSelected : colors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Setting with an on/off switch that keeps its own state.
class SwitchRow extends StatefulWidget {
  const SwitchRow(
    this.label, {
    super.key,
    this.value = true,
    this.onChanged,
    this.keep,
  });

  /// Name to remember the state under, for settings.
  final String? keep;

  final String label;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  State<SwitchRow> createState() => _SwitchRowState();
}

class _SwitchRowState extends State<SwitchRow> {
  late bool _value = recall(widget.keep, widget.value);

  void _toggle() {
    setState(() => _value = !_value);
    remember(widget.keep, _value);
    widget.onChanged?.call(_value);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return MergeSemantics(
      child: Semantics(
        toggled: _value,
        child: Material(
          color: colors.card,
          clipBehavior: Clip.antiAlias,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: _toggle,
            child: Container(
              constraints: const BoxConstraints(minHeight: 54),
              padding: const EdgeInsetsDirectional.only(start: 14, end: 12),
              child: Row(
                spacing: 12,
                children: [
                  Expanded(
                    child: Text(
                      widget.label,
                      style: AppText.medium(
                        14,
                        line: 22,
                        color: colors.textPrimary,
                      ),
                    ),
                  ),
                  AppSwitch(value: _value),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value});

  final bool value;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 160),
      width: 46,
      height: 26,
      padding: const EdgeInsets.all(3),
      alignment: value ? Alignment.centerRight : Alignment.centerLeft,
      decoration: BoxDecoration(
        color: value ? colors.brand : colors.neutral,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Container(
        width: 20,
        height: 20,
        decoration: const BoxDecoration(
          color: Color(0xFFFFFFFF),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

/// Progress through the steps of an operation.
class StepBar extends StatelessWidget {
  const StepBar({
    super.key,
    required this.count,
    required this.current,
    this.height = 4,
  });

  final int count;

  /// Steps done so far, counting the open one.
  final int current;
  final double height;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      label: 'الخطوة $current من $count',
      child: Row(
        spacing: 6,
        children: [
          for (var i = 0; i < count; i++)
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 280),
                height: height,
                decoration: BoxDecoration(
                  color: i < current ? colors.brand : colors.neutral,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Vertical single selection with radio marks, used in filters.
class RadioList extends StatefulWidget {
  const RadioList(
    this.labels, {
    super.key,
    this.tones,
    this.selected = 0,
    this.gap = 8,
    this.onChanged,
  });

  final ValueChanged<int>? onChanged;
  final List<String> labels;

  /// Label colours, one for each label.
  final List<Tone>? tones;
  final int selected;
  final double gap;

  @override
  State<RadioList> createState() => _RadioListState();
}

class _RadioListState extends State<RadioList> {
  late int _selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      spacing: widget.gap,
      children: [
        for (final (i, label) in widget.labels.indexed)
          MergeSemantics(
            child: Semantics(
              checked: i == _selected,
              inMutuallyExclusiveGroup: true,
              child: TapSurface(
                color: colors.card,
                radius: 13,
                onTap: () {
                  setState(() => _selected = i);
                  widget.onChanged?.call(i);
                },
                child: Container(
                  constraints: const BoxConstraints(minHeight: 54),
                  padding: const EdgeInsetsDirectional.only(start: 14, end: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          style: AppText.medium(
                            15,
                            line: 24,
                            color: switch (widget.tones?[i]) {
                              null || Tone.neutral => colors.textPrimary,
                              final tone => colors.tone(tone).text,
                            },
                          ),
                        ),
                      ),
                      _RadioMark(selected: i == _selected),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _RadioMark extends StatelessWidget {
  const _RadioMark({required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      width: 20,
      height: 20,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: selected ? colors.brand : colors.sheetHandle,
          width: 1.5,
        ),
      ),
      child: selected
          ? Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.brand,
              ),
            )
          : null,
    );
  }
}

import '../../core/widgets/kit.dart';
import '../../data/shop.dart';

/// One invoice of a section, with what the filters look at.
class InvoiceEntry {
  const InvoiceEntry({
    required this.item,
    required this.time,
    required this.amount,
    required this.state,
    required this.words,
    required this.row,
  });

  /// The [Sale], [Purchase] or [GoodsReturn] to open.
  final Object item;
  final DateTime time;

  /// Counted in the summary. Zero for a cancelled one.
  final num amount;

  /// Matched by the filter of states.
  final String state;

  /// Matched by the search.
  final List<String?> words;
  final ActivityData row;
}

/// Label of a cancelled invoice, whatever it was before.
const cancelledLabel = 'ملغاة';

/// Everything that differs between sales, purchases and returns.
class InvoiceSection {
  const InvoiceSection({
    required this.label,
    required this.newLabel,
    required this.newIcon,
    required this.newTo,
    required this.searchHint,
    required this.periodTo,
    required this.stateTo,
    required this.allStates,
    required this.linkLabel,
    required this.linkIcon,
    required this.linkTo,
    required this.summaryIcon,
    required this.summaryTitle,
    required this.noun,
    required this.entries,
    this.total,
  });

  final String label;
  final String newLabel;
  final AppIcons newIcon;
  final String newTo;
  final String searchHint;

  /// Sheet that picks the period.
  final String periodTo;

  /// Sheet that picks the state, and its choice that hides nothing.
  final String stateTo;
  final String allStates;

  /// The highlighted button next to the filters.
  final String Function(Shop shop) linkLabel;
  final AppIcons linkIcon;
  final String linkTo;
  final AppIcons summaryIcon;
  final String Function(bool today) summaryTitle;

  /// One of them, and three.
  final (String, String) noun;
  final Iterable<InvoiceEntry> Function(Shop shop) entries;

  /// The whole of a period, when it is not the sum of its [entries].
  final num Function(Shop shop, Period period)? total;
}

import '../../core/widgets/field_options.dart';
import '../../data/shop.dart';

/// Which movements of a debtor the list shows.
class MovementFilter {
  const MovementFilter(this.period, this.type);

  static const all = MovementFilter('كل التواريخ', 'كل الحركات');

  final String period;
  final String type;

  bool shows(LedgerEntry entry) {
    final inPeriod =
        period == FieldOptions.debtPeriods.first ||
        Period.named(period).contains(entry.time);
    final kinds = switch (FieldOptions.debtMovements.indexOf(type)) {
      1 => const [LedgerKind.sale],
      2 => const [LedgerKind.manual, LedgerKind.opening],
      3 => const [LedgerKind.payment],
      4 => const [LedgerKind.saleReturn],
      5 => const [LedgerKind.waiver],
      _ => LedgerKind.values,
    };
    return inPeriod && kinds.contains(entry.kind);
  }
}

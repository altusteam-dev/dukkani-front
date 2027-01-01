import '../../data/shop.dart';

/// The movement whose screen is open, with the balance it left. A payment of
/// the open debtor when none was chosen.
(LedgerEntry, num) get openMovement {
  final movements = shop.debtor.movements.toList();
  final chosen = shop.opened<LedgerEntry>();
  return movements.where((m) => m.$1 == chosen).firstOrNull ??
      movements.where((m) => m.$1.kind == LedgerKind.payment).firstOrNull ??
      movements.firstOrNull ??
      (LedgerEntry(LedgerKind.opening, 0, now()), 0);
}

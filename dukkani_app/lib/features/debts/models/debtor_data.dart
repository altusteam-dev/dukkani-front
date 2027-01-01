import '../../../core/dates.dart';
import '../../../core/format.dart';
import '../../../core/widgets/app_icon.dart';

export '../../../core/dates.dart';
export '../../../core/format.dart';

/// What a movement does to a debt.
enum LedgerKind {
  opening('رصيد افتتاحي', AppIcons.wallet),
  manual('دين يدوي', AppIcons.debtLine),
  sale('بيع', AppIcons.receipt),
  payment('تسديد نقدي', AppIcons.payment),
  saleReturn('مرتجع بيع', AppIcons.returns),
  waiver('إعفاء جزئي', AppIcons.waiver);

  const LedgerKind(this.label, this.icon);

  final String label;
  final AppIcons icon;
}

class LedgerEntry {
  const LedgerEntry(
    this.kind,
    this.amount,
    this.time, {
    this.invoice,
    this.note,
    this.method,
    this.reversed = false,
  });

  final LedgerKind kind;

  /// Negative when the debt goes down.
  final num amount;
  final DateTime time;

  /// Number of the invoice, for sales.
  final String? invoice;
  final String? note;

  /// How a payment was received.
  final String? method;

  /// Undone by a later correction, so it no longer counts.
  final bool reversed;

  num get effect => reversed ? 0 : amount;
  String get title => invoice == null ? kind.label : '${kind.label} #$invoice';

  /// Amount with its sign, kept left to right inside Arabic text.
  String get signedAmount => signed(amount);

  LedgerEntry copyWith({num? amount, String? note, bool? reversed}) =>
      LedgerEntry(
        kind,
        amount ?? this.amount,
        time,
        invoice: invoice,
        note: note ?? this.note,
        method: method,
        reversed: reversed ?? this.reversed,
      );
}

class DebtorData {
  const DebtorData({
    required this.id,
    required this.name,
    this.ledger = const [],
    this.phone,
    this.address,
    this.notes,
    this.archived = false,
  });

  final String id;
  final String name;

  /// Oldest first.
  final List<LedgerEntry> ledger;
  final String? phone;
  final String? address;
  final String? notes;
  final bool archived;

  num get balance => ledger.fold(0, (sum, entry) => sum + entry.effect);

  String get since =>
      ledger.isEmpty ? 'لا توجد حركات' : 'مدين منذ ${ledger.first.time.named}';

  /// What happened last and when.
  String get lastActivity {
    if (archived) return 'مؤرشف';
    final last = ledger.lastOrNull;
    if (last == null) return 'لا توجد حركات بعد';
    final what = switch (last.kind) {
      LedgerKind.sale => 'بيع بالدين',
      LedgerKind.payment => 'تسديد',
      LedgerKind.waiver => 'إعفاء',
      final kind => kind.label,
    };
    return '$what · ${last.time.relative}';
  }

  /// Each entry with the balance it left, oldest first.
  Iterable<(LedgerEntry, num)> get movements sync* {
    num balance = 0;
    for (final entry in ledger) {
      balance += entry.effect;
      yield (entry, balance);
    }
  }

  DebtorData copyWith({
    String? name,
    List<LedgerEntry>? ledger,
    String? phone,
    String? address,
    String? notes,
    bool? archived,
  }) => DebtorData(
    id: id,
    name: name ?? this.name,
    ledger: ledger ?? this.ledger,
    phone: phone ?? this.phone,
    address: address ?? this.address,
    notes: notes ?? this.notes,
    archived: archived ?? this.archived,
  );
}

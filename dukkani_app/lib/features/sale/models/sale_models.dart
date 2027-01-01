import '../../../data/models.dart';

export '../../../data/sale_draft.dart' show SaleType;

/// A line opened in the edit sheet. [save] gets null when it is deleted.
class LineEdit {
  const LineEdit(this.line, this.save);

  final Line line;
  final void Function(Line? line) save;
}

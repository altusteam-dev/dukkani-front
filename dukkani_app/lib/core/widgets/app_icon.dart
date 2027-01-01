import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

/// Icons exported from the design, one file for both modes.
enum AppIcons {
  arrowLeft('arrow_left'),
  back('back'),
  backup('backup'),
  bag('bag'),
  barcodeScan('barcode_scan'),
  bell('bell'),
  bellLine('bell_line'),
  bottle('bottle'),
  box('box'),
  calendar('calendar'),
  calendarLine('calendar_line'),
  camera('camera'),
  cash('cash'),
  check('check'),
  chevronLeft('chevron_left'),
  clock('clock'),
  close('close'),
  cup('cup'),
  debt('debt'),
  debtLine('debt_line'),
  document('document'),
  down('down'),
  download('download'),
  edit('edit'),
  exchange('exchange'),
  expenses('expenses'),
  file('file'),
  filter('filter'),
  flash('flash'),
  grid('grid'),
  heart('heart'),
  history('history'),
  image('image'),
  info('info'),
  inventory('inventory'),
  keyboard('keyboard'),
  leaf('leaf'),
  location('location'),
  lock('lock'),
  minus('minus'),
  more('more'),
  navDebts('nav_debts'),
  navHome('nav_home'),
  navInvoices('nav_invoices'),
  navMore('nav_more'),
  navProducts('nav_products'),
  note('note'),
  payment('payment'),
  phone('phone'),
  plus('plus'),
  receipt('receipt'),
  receiptPlus('receipt_plus'),
  refresh('refresh'),
  reports('reports'),
  returns('returns'),
  save('save'),
  scan('scan'),
  search('search'),
  settings('settings'),
  share('share'),
  star('star'),
  statement('statement'),
  store('store'),
  swap('swap'),
  tag('tag'),
  trash('trash'),
  undo('undo'),
  user('user'),
  userEdit('user_edit'),
  userPlus('user_plus'),
  waiver('waiver'),
  wallet('wallet'),
  warning('warning');

  const AppIcons(this._file);

  final String _file;

  String get asset => 'assets/icons/$_file.svg';
}

class AppIcon extends StatelessWidget {
  const AppIcon(
    this.icon, {
    super.key,
    required this.size,
    required this.color,
    this.opacity = 1,
  });

  final AppIcons icon;
  final double size;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    icon.asset,
    width: size,
    height: size,
    excludeFromSemantics: true,
    colorFilter: ColorFilter.mode(
      color.withValues(alpha: opacity),
      BlendMode.srcIn,
    ),
  );
}

/// Multi-colour illustrations, drawn as they are in both modes.
enum AppArt {
  cleaning('cleaning'),
  dairy('dairy'),
  drinks('drinks'),
  food('food'),
  frozen('frozen'),
  personalCare('personal_care'),
  produce('produce'),
  productSample('product_sample'),
  sweets('sweets');

  const AppArt(this._file);

  final String _file;

  String get asset => 'assets/art/$_file.svg';
}

class AppArtwork extends StatelessWidget {
  const AppArtwork(this.art, {super.key, this.width, this.height});

  final AppArt art;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    art.asset,
    width: width,
    height: height,
    excludeFromSemantics: true,
  );
}

import 'package:material_ui/material_ui.dart';

import '../../../data/shop.dart';

/// Opens the camera to find one product. Null if the person went back.
Future<Product?> scanProduct(BuildContext context) async {
  final barcode = await Navigator.of(context)
      .pushNamed<Object?>('/sale/find-barcode');
  return barcode is String ? shop.productByBarcode(barcode) : null;
}

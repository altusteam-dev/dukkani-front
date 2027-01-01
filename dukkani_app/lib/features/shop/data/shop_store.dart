import 'package:flutter/foundation.dart';

import '../demo/shop_demo.dart';
import '../models/shop_data.dart';

/// The shop's details, kept in memory until the database exists. Every screen
/// that names the shop or its owner reads them from here.
final shopStore = ValueNotifier<ShopData>(shopDemo);

/// What the printed invoice shows.
final invoiceDesignStore = ValueNotifier<InvoiceDesign>(invoiceDesignDemo);

import 'package:flutter/widgets.dart';

import 'screens/add_category_screen.dart';
import 'screens/add_packaging_screen.dart';
import 'screens/add_product_screen.dart';
import 'screens/add_scanned_product_screen.dart';
import 'screens/archive_blocked_screen.dart';
import 'screens/archive_category_screen.dart';
import 'screens/archive_product_sheet.dart';
import 'screens/archived_products_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/category_options_sheet.dart';
import 'screens/category_screen.dart';
import 'screens/delete_category_sheet.dart';
import 'screens/delete_product_screen.dart';
import 'screens/edit_category_screen.dart';
import 'screens/edit_packaging_screen.dart';
import 'screens/edit_product_screen.dart';
import 'screens/packaging_screen.dart';
import 'screens/photo_options_sheet.dart';
import 'screens/photo_source_sheet.dart';
import 'screens/product_details_screen.dart';
import 'screens/product_options_sheet.dart';
import 'screens/products_screen.dart';
import 'screens/products_trash_screen.dart';
import 'screens/unit_of_measure_screen.dart';

final Map<String, WidgetBuilder> productsRoutes = {
  '/products/add': (_) => const AddProductScreen(),
  '/products/add-with-photo': (_) => const AddProductScreen(hasPhoto: true),
  '/products/add-scanned': (_) => const AddScannedProductScreen(),
  '/products/edit': (_) => const EditProductScreen(),
  '/products': (_) => const ProductsScreen(),
  '/products/categories': (_) => const CategoriesScreen(),
  '/products/category': (_) => const CategoryScreen(),
  '/products/categories/archive': (_) => const ArchiveCategoryScreen(),
  '/products/categories/add': (_) => const AddCategoryScreen(),
  '/products/categories/edit': (_) => const EditCategoryScreen(),
  '/products/details': (_) => const ProductDetailsScreen(),
  '/products/archive-blocked': (_) => const ArchiveBlockedScreen(),
  '/products/archived': (_) => const ArchivedProductsScreen(),
  '/products/trash': (_) => const ProductsTrashScreen(),
  '/products/delete': (_) => const DeleteProductScreen(),
  '/products/unit': (_) => const UnitOfMeasureScreen(),
  '/products/packaging': (_) => const PackagingScreen(),
  '/products/packaging/add': (_) => const AddPackagingScreen(),
  '/products/packaging/edit': (_) => const EditPackagingScreen(),
};

final Map<String, WidgetBuilder> productsSheets = {
  '/products/photo-source': (_) => const PhotoSourceSheet(),
  '/products/photo-options': (_) => const PhotoOptionsSheet(),
  '/products/categories/options': (_) => const CategoryOptionsSheet(),
  '/products/categories/delete': (_) => const DeleteCategorySheet(),
  '/products/options': (_) => const ProductOptionsSheet(),
  '/products/archive': (_) => const ArchiveProductSheet(),
};

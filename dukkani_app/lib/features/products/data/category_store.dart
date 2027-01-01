import 'package:flutter/widgets.dart';

import '../demo/category_demo.dart';
import '../models/category_data.dart';

/// The shop's categories, kept in memory until the database exists. Every
/// screen that lists categories listens to this.
class CategoryStore extends ValueNotifier<List<CategoryData>> {
  CategoryStore() : super(CategoryDemo.categories);

  void add(CategoryData category) => value = [...value, category];

  void update(CategoryData category) => value = [
    for (final item in value) item.id == category.id ? category : item,
  ];

  void remove(CategoryData category) =>
      value = value.where((item) => item.id != category.id).toList();

  List<String> get names => [for (final item in value) item.name];

  /// Empty when the category was deleted.
  String nameOf(String id) =>
      value.where((item) => item.id == id).firstOrNull?.name ?? '';

  /// Id of the category called [name], or of the first one.
  String idOf(String name) =>
      (value.where((item) => item.name == name).firstOrNull ??
              value.firstOrNull)
          ?.id ??
      '';

  /// Category the current screen was opened with, as it is now.
  static CategoryData of(BuildContext context) {
    final category = ModalRoute.of(context)?.settings.arguments;
    if (category is! CategoryData) return CategoryDemo.categories.first;
    return categoryStore.value
            .where((item) => item.id == category.id)
            .firstOrNull ??
        category;
  }
}

final categoryStore = CategoryStore();

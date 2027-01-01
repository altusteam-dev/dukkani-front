import 'package:flutter/widgets.dart';

import '../../../core/widgets/app_icon.dart';
import '../widgets/category_art.dart';

/// Icons a shop owner can give a category, with a surface made for each.
enum CategoryIcon {
  tag(AppIcons.tag, Color(0xFFF1E9D5)),
  box(AppIcons.box, Color(0xFFEEE9DD)),
  bag(AppIcons.bag, Color(0xFFF4E9CE)),
  cup(AppIcons.cup, Color(0xFFEDE5D2)),
  star(AppIcons.star, Color(0xFFF5EBCF)),
  grid(AppIcons.grid, Color(0xFFE8E3D8)),
  leaf(AppIcons.leaf, Color(0xFFE5EBDF)),
  bottle(AppIcons.bottle, Color(0xFFF0E6DC));

  const CategoryIcon(this.icon, this.surface);

  final AppIcons icon;

  /// The same in both modes.
  final Color surface;
}

class CategoryData {
  const CategoryData({
    required this.id,
    required this.name,
    this.art,
    this.icon = CategoryIcon.tag,
    this.readyMade = false,
  });

  final String id;
  final String name;

  /// Illustration. Without it the category shows [icon].
  final ShopCategory? art;
  final CategoryIcon icon;

  /// Came with the app, not added by the owner.
  final bool readyMade;

  CategoryData edited({
    required String name,
    required ShopCategory? art,
    required CategoryIcon icon,
  }) => CategoryData(
    id: id,
    name: name,
    art: art,
    icon: icon,
    readyMade: readyMade,
  );
}

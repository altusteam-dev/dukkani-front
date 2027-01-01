/// Sample content only. Replace with real data later.
library;

import '../models/category_data.dart';
import '../widgets/category_art.dart';

abstract final class CategoryDemo {
  static const categories = [
    CategoryData(
      id: 'food',
      name: 'الأغذية',
      art: ShopCategory.food,
      readyMade: true,
    ),
    CategoryData(
      id: 'drinks',
      name: 'المشروبات',
      art: ShopCategory.drinks,
      readyMade: true,
    ),
    CategoryData(
      id: 'dairy',
      name: 'الألبان',
      art: ShopCategory.dairy,
      readyMade: true,
    ),
    CategoryData(
      id: 'sweets',
      name: 'الحلويات',
      art: ShopCategory.sweets,
      readyMade: true,
    ),
    CategoryData(
      id: 'cleaning',
      name: 'المنظفات',
      art: ShopCategory.cleaning,
      readyMade: true,
    ),
    CategoryData(
      id: 'produce',
      name: 'الخضار والفواكه',
      art: ShopCategory.produce,
      readyMade: true,
    ),
    CategoryData(
      id: 'frozen',
      name: 'المجمدات',
      art: ShopCategory.frozen,
      readyMade: true,
    ),
    CategoryData(
      id: 'personalCare',
      name: 'العناية الشخصية',
      art: ShopCategory.personalCare,
      readyMade: true,
    ),
    CategoryData(id: 'kitchen', name: 'مستلزمات المطبخ'),
  ];
}

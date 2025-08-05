import 'subcategory.dart';

class Category {
  final int id;
  final String name;
  final List<SubCategory> subCategory;

  Category({
    required this.id,
    required this.name,
    required this.subCategory,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      subCategory: (json['subCategory'] as List)
          .map((subCategory) => SubCategory.fromJson(subCategory))
          .toList(),
    );
  }

  int get totalQuantity {
    return subCategory.fold(0, (sum, subCategory) => sum + subCategory.totalQuantity);
  }
} 
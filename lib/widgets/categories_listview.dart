import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/widgets/category_card.dart';

class CategoriesListview extends StatelessWidget {
  const CategoriesListview({super.key});
  final List<CategoryModel> categories = const [
    CategoryModel(image: 'assets/images/images_5.jpg', name: 'science'),
    CategoryModel(image: 'assets/images/images_2.jpg', name: 'business'),
    CategoryModel(image: 'assets/images/images_4.jpg', name: 'sports'),
    CategoryModel(image: 'assets/images/images_7.jpg', name: 'technology'),
    CategoryModel(image: 'assets/images/images_9.jpg', name: 'art'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 90,
        child: ListView.builder(
            itemCount: categories.length,
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
              return CategoryCard(
                category: categories[index],
              );
            }));
  }
}

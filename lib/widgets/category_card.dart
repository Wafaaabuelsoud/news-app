import 'package:flutter/material.dart';
import 'package:news_app/models/category_model.dart';
import 'package:news_app/views/category_view.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});
  final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) {
            return CategoryView(
              category: category.name,
            );
          }),
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Container(
          height: 90,
          width: 165,
          decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill, //عشان الصوره تاخد ابعاد ال container
                image: AssetImage(category.image),
              ),
              borderRadius: BorderRadius.circular(12)),
          child: Center(
            child: Text(
              category.name,
              style: const TextStyle(
                  color: Color.fromARGB(235, 235, 225, 225),
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
          ),
        ),
      ),
    );
  }
}

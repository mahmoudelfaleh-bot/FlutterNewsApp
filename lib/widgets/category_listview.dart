import 'package:flutter/material.dart';
import 'package:flutter_newsapp/models/category_model.dart';
import 'package:flutter_newsapp/widgets/category_card.dart';

class CategoryListVeiw extends StatelessWidget {
  CategoryListVeiw({super.key});

  final List<CategoryModel> categories = [
    CategoryModel(categoryName: "General", image: "assets/general.jpeg"),
    CategoryModel(categoryName: "Sports", image: "assets/sports.jpeg"),
    CategoryModel(categoryName: "Technology", image: "assets/technology.jpeg"),
    CategoryModel(categoryName: "Health", image: "assets/health.jpeg"),

    CategoryModel(categoryName: "science", image: "assets/science.jpeg"),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: ListView.builder(
        itemCount: categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}

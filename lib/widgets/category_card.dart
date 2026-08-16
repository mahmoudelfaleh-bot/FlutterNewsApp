import 'package:flutter/material.dart';
import 'package:flutter_newsapp/models/category_model.dart';
import 'package:flutter_newsapp/views/categoryview.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({super.key, required this.category});

  final CategoryModel category;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          splashColor: const Color.fromARGB(255, 225, 159, 59).withOpacity(0.5),
          highlightColor: const Color.fromARGB(
            180,
            249,
            150,
            0,
          ).withOpacity(0.5),
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) {
                  return CategoryView(category: category.categoryName!);
                },
              ),
            );
          },
          child: Ink(
            height: 50,
            width: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: const Color(0xFF353638),
            ),
            child: Center(
              child: Text(
                category.categoryName!,
                style: const TextStyle(
                  color: Color.fromARGB(255, 202, 201, 201),
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_newsapp/widgets/news_title_listview_builder.dart';

class CategoryView extends StatelessWidget {
  const CategoryView({super.key, required this.category});
  final String category;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffF5F6FA),
        elevation: 0,
        centerTitle: false,

        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded),
              iconSize: 20,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),

        title: Text(
          category,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: const Color.fromARGB(221, 0, 0, 0),
            shadows: [
              Shadow(
                color: const Color.fromARGB(
                  255,
                  189,
                  188,
                  188,
                ).withOpacity(0.8),
                offset: Offset(2, 2),
                blurRadius: 2,
              ),
            ],
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [NewTitleListViewBuilder(category: category)],
      ),
    );
  }
}

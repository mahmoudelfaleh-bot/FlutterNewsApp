import 'package:flutter/material.dart';
import 'package:flutter_newsapp/widgets/category_listview.dart';
import 'package:flutter_newsapp/widgets/news_title_listview_builder.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "News",

              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,

                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.2),
                    offset: Offset(3, 3),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
            Text(
              "Hub",
              style: TextStyle(
                fontSize: 28,
                color: Color.fromARGB(255, 243, 152, 33),
                fontWeight: FontWeight.bold,
                shadows: [
                  Shadow(
                    color: Colors.black.withOpacity(0.2),
                    offset: Offset(3, 3),
                    blurRadius: 4,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: CategoryListVeiw()),
          NewTitleListViewBuilder(category: "general"),
        ],
      ),
    );
  }
}

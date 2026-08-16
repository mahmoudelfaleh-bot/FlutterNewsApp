import 'package:flutter/material.dart';
import 'package:flutter_newsapp/widgets/category_listview.dart';
import 'package:flutter_newsapp/widgets/news_title_listview_builder.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF222325),

      appBar: AppBar(
        backgroundColor: const Color(0xFF222325),
        toolbarHeight: 80,

        title: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Daily',
                style: GoogleFonts.bodoniModa(
                  fontSize: 40,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Stay informed. stay curious.',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 20.0),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: CategoryListVeiw()),
            NewTitleListViewBuilder(category: "general"),
          ],
        ),
      ),
    );
  }
}

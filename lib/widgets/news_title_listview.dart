// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_newsapp/models/article_model.dart';
// import 'package:flutter_newsapp/services/news_service.dart';
// import 'package:flutter_newsapp/widgets/news_title.dart';

// class NewsTitle_ListView extends StatelessWidget {
//   List<ArticleModel> articles = [];

//   NewsTitle_ListView({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return Container();
//   }
// }

// Widget build(BuildContext context) {
//   return SliverList(
//     delegate: SliverChildBuilderDelegate((context, index) {
//       return NewsTitle(articleModel: articles[index]);
//     }, childCount: articles.length),
//   );
// }
import 'package:flutter/material.dart';
import 'package:flutter_newsapp/models/article_model.dart';
import 'package:flutter_newsapp/widgets/news_title.dart';

class NewsTitleListView extends StatelessWidget {
  final List<ArticleModel> articles;

  const NewsTitleListView({
    super.key,
    required this.articles,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return NewsTitle(
            articleModel: articles[index],
          );
        },
        childCount: articles.length,
      ),
    );
  }
}

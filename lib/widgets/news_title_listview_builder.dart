import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:flutter_newsapp/models/article_model.dart';
import 'package:flutter_newsapp/services/news_service.dart';
import 'package:flutter_newsapp/widgets/news_title_listview.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NewTitleListViewBuilder extends StatefulWidget {
  const NewTitleListViewBuilder({super.key, required this.category});

  final String category;

  @override
  State<NewTitleListViewBuilder> createState() =>
      _NewTitleListViewBuilderState();
}

class _NewTitleListViewBuilderState extends State<NewTitleListViewBuilder> {
  // List<ArticleModel> articles = [];
  // bool isLoading = true;
  // @override
  // void initState() {
  //   super.initState();
  //   getGeneralNews();
  // }

  // Future<void> getGeneralNews() async {
  //   articles = await NewsService(Dio()).getNews();
  //   setState(() {
  //     isLoading = false;
  //   });
  // }
  var future;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = NewsService(Dio()).getTopHeadlines(category: widget.category);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<ArticleModel>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return NewsTitleListView(articles: snapshot.data!);
        } else if (snapshot.hasError) {
          return ErrorMessage();
        } else {
          return Skeletonizer.sliver(
            enabled: true,
            child: NewsTitleListView(
              articles: List.generate(
                5,
                (_) => ArticleModel(
                  title: 'Loading...',
                  subtitle: 'Loading...',
                  urlToImage: 'https://picsum.photos/600/400',

                  url: '',
                ),
              ),
            ),
          );
        }
      },
    );

    // return isLoading
    //     ? SliverToBoxAdapter(
    //         child: const Center(child: CircularProgressIndicator()),
    //       )
    //     :articles.isNotEmpty? NewsTitleListView(articles: articles) : SliverToBoxAdapter(
    //         child: const Center(
    //           child: Text("No news available ,try again later"),
    //         ),
    //       );
  }
}

class LoadingIndecator extends StatelessWidget {
  const LoadingIndecator({super.key});
  final String loadingMessage = "Loading news...";

  @override
  Widget build(BuildContext context) {
    return const SliverToBoxAdapter(
      child: Center(child: CircularProgressIndicator()),
    );
  }
}

class ErrorMessage extends StatelessWidget {
  const ErrorMessage({super.key});
  final String errorMessage = " 😕something went wrong try again later";

  @override
  Widget build(BuildContext context) {
    return const SliverToBoxAdapter(
      child: Center(child: Text(" 😕something went wrong try again later")),
    );
  }
}

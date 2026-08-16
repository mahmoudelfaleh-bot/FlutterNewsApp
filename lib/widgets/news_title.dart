import 'package:flutter/material.dart';
import 'package:flutter_newsapp/models/article_model.dart';
import 'package:flutter_newsapp/views/web_view_screen.dart';

class NewsTitle extends StatelessWidget {
  const NewsTitle({super.key, required this.articleModel});

  final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        debugPrint(articleModel.url);

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => WebViewScreen(url: articleModel.url),
          ),
        );
      },
      child: Container(
        color: const Color.fromARGB(0, 0, 0, 0),

        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Container(
            constraints: const BoxConstraints(minHeight: 420),
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFF353638),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.25),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(7)),

                  child: Image.network(
                    articleModel.urlToImage ??
                        "https://images.unsplash.com/photo-1682685794700-1f3e7c8d9b2e?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8&auto=format&fit=crop&w=1170&q=80",
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0, right: 8.0),
                  child: Text(
                    articleModel.title,

                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 8.0,
                    right: 8.0,
                    bottom: 8.0,
                  ),
                  child: Text(
                    articleModel.subtitle ?? " ",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      color: const Color.fromARGB(255, 255, 255, 255),
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

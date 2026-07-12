class ArticleModel {
  final String? urlToImage;
  final String title;
  final String? subtitle;
  final String url;

  ArticleModel({
    required this.urlToImage,
    required this.title,
    required this.subtitle,
    required this.url,
  });

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      urlToImage: json['urlToImage'],
      title: json['title'],
      subtitle: json['description'],
      url: json['url'],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import '../models/news_model.dart';

class DetailPage extends StatelessWidget {
  final NewsModel news;

  const DetailPage({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(news.source)),
      body: WebViewWidget(controller: WebViewController()..loadRequest(Uri.parse(news.url))),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:mctvnewsapp/linkapi.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:mctvnewsapp/view/screen/widget/mctvfooter.dart';

class PageOne extends StatelessWidget {
  final String pageHeader;
  final String postImage;
  final String titleContent;
  final String imageContent;
  final String mainContent;
  final String contentParagraph;
  final String authorImage;
  final String authorName;
  final String datePublished;

  const PageOne(
      {Key? key,
      required this.pageHeader,
      required this.postImage,
      required this.titleContent,
      required this.imageContent,
      required this.mainContent,
      required this.contentParagraph,
      required this.authorImage,
      required this.authorName,
      required this.datePublished})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 23, 13, 165),
        title: const Text('MCTVOnlineNews'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              "${AppLink.imageststatic}/$postImage",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),
            Text(
              pageHeader,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 23, 13, 165),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _parseHtmlToText(titleContent),
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 20,
                height: 1.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _parseHtmlToText(mainContent),
              textAlign: TextAlign.justify,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              _parseHtmlToText(contentParagraph),
              textAlign: TextAlign.justify,
              style: const TextStyle(
                  fontSize: 18,
                  height: 1.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            const SizedBox(height: 12),
            Image.network("${AppLink.imageststatic}/$authorImage",
                width: double.infinity, height: 100),
            const SizedBox(height: 12),
            Text(
              _parseHtmlToText(authorName),
              style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            const SizedBox(height: 12),
            Text(
              _parseHtmlToText(datePublished),
              style: const TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.black),
            ),
            const MctvFooter(),
          ],
        ),
      ),
    );
  }

  String _parseHtmlToText(String htmlString) {
    final document = html_parser.parse(htmlString);
    return (document.body?.text ?? '').replaceAll('\u00A0', ' ').trim();
  }
}

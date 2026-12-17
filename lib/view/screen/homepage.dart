// ignore_for_file: prefer_const_constructors_in_immutables, avoid_unnecessary_containers, prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mctvnewsapp/controller/ads_controller.dart';
import 'package:mctvnewsapp/controller/business_controller.dart';
import 'package:mctvnewsapp/controller/localnews_controller.dart';
import 'package:mctvnewsapp/controller/policebeat_controller.dart';
import 'package:mctvnewsapp/linkapi.dart';
import 'package:html/parser.dart' as html_parser;
import 'package:mctvnewsapp/view/screen/page1.dart';
import 'package:mctvnewsapp/view/screen/page2.dart';
import 'package:mctvnewsapp/view/screen/page3.dart';
import 'package:intl/intl.dart';
import 'package:mctvnewsapp/view/screen/widget/mctvfooter.dart';

class HomePage extends StatefulWidget {
  HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AdsControllerImp _adsController = Get.put(AdsControllerImp());
  final PageController _pageController = PageController(initialPage: 0);
  Timer? _carouselTimer;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _carouselTimer?.cancel(); // Cancel any existing timer before starting
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (_adsController.data.isEmpty || !_pageController.hasClients) return;

      if (_currentPage < _adsController.data.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }

      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _carouselTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Get.put(LocalNewsControllerImp());
    Get.put(PoliceBeatControllerImp());
    Get.put(BusinessControllerImp());
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 23, 13, 165),
        title: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'MCTVOnlineNews',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            StreamBuilder<DateTime>(
              stream: Stream.periodic(
                const Duration(seconds: 1),
                (_) => DateTime.now().toUtc().add(const Duration(hours: 8)),
              ),
              builder: (context, snapshot) {
                final manilaTime = snapshot.data ??
                    DateTime.now().toUtc().add(const Duration(hours: 8));

                // Output example: Sunday, Dec 13, 2026 • 9:00:00 AM PHT
                final formattedDate =
                    '${DateFormat('EEEE, MMM d, y • h:mm:ss a').format(manilaTime)} ';

                return Text(
                  formattedDate,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GetBuilder<LocalNewsControllerImp>(
              builder: (controller) {
                if (controller.data.isEmpty) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return SizedBox(
                  height:
                      520, // Required bounded height for horizontal PageView
                  child: PageView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.data.length,
                    itemBuilder: (context, index) {
                      return NewsArticleCard(
                        pageHeader: controller.data[index].pageHeader ?? '',
                        postImage: controller.data[index].postImage ?? '',
                        titleContent: controller.data[index].titleContent ?? '',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PageOne(
                                pageHeader:
                                    controller.data[index].pageHeader ?? '',
                                postImage:
                                    controller.data[index].postImage ?? '',
                                titleContent:
                                    controller.data[index].titleContent ?? '',
                                imageContent:
                                    controller.data[index].imageContent ?? '',
                                mainContent:
                                    controller.data[index].mainContent ?? '',
                                contentParagraph:
                                    controller.data[index].contentParagraph ??
                                        '',
                                authorImage:
                                    controller.data[index].authorImage ?? '',
                                authorName:
                                    controller.data[index].authorName ?? '',
                                datePublished:
                                    controller.data[index].datePublished ?? '',
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
            GetBuilder<PoliceBeatControllerImp>(
              builder: (controller) {
                if (controller.data.isEmpty) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return SizedBox(
                  height:
                      520, // Required bounded height for horizontal PageView
                  child: PageView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.data.length,
                    itemBuilder: (context, index) {
                      return NewsArticleCard(
                        pageHeader: controller.data[index].pageHeader ?? '',
                        postImage: controller.data[index].postImage ?? '',
                        titleContent: controller.data[index].titleContent ?? '',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PageTwo(
                                pageHeader:
                                    controller.data[index].pageHeader ?? '',
                                postImage:
                                    controller.data[index].postImage ?? '',
                                titleContent:
                                    controller.data[index].titleContent ?? '',
                                imageContent:
                                    controller.data[index].imageContent ?? '',
                                mainContent:
                                    controller.data[index].mainContent ?? '',
                                contentParagraph:
                                    controller.data[index].contentParagraph ??
                                        '',
                                authorImage:
                                    controller.data[index].authorImage ?? '',
                                authorName:
                                    controller.data[index].authorName ?? '',
                                datePublished:
                                    controller.data[index].datePublished ?? '',
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
            GetBuilder<BusinessControllerImp>(
              builder: (controller) {
                if (controller.data.isEmpty) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return SizedBox(
                  height:
                      520, // Required bounded height for horizontal PageView
                  child: PageView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.data.length,
                    itemBuilder: (context, index) {
                      return NewsArticleCard(
                        pageHeader: controller.data[index].pageHeader ?? '',
                        postImage: controller.data[index].postImage ?? '',
                        titleContent: controller.data[index].titleContent ?? '',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PageThree(
                                pageHeader:
                                    controller.data[index].pageHeader ?? '',
                                postImage:
                                    controller.data[index].postImage ?? '',
                                titleContent:
                                    controller.data[index].titleContent ?? '',
                                imageContent:
                                    controller.data[index].imageContent ?? '',
                                mainContent:
                                    controller.data[index].mainContent ?? '',
                                contentParagraph:
                                    controller.data[index].contentParagraph ??
                                        '',
                                authorImage:
                                    controller.data[index].authorImage ?? '',
                                authorName:
                                    controller.data[index].authorName ?? '',
                                datePublished:
                                    controller.data[index].datePublished ?? '',
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
            GetBuilder<AdsControllerImp>(
              builder: (controller) {
                if (controller.data.isEmpty) {
                  return const SizedBox(
                    height: 200,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                return Column(
                  children: [
                    SizedBox(
                      height: 520,
                      child: NotificationListener<ScrollNotification>(
                        // Pauses auto-scroll while user is dragging, restarts after
                        onNotification: (notification) {
                          if (notification is ScrollStartNotification &&
                              notification.dragDetails != null) {
                            _carouselTimer?.cancel();
                          } else if (notification is ScrollEndNotification) {
                            _startAutoScroll();
                          }
                          return false;
                        },
                        child: PageView.builder(
                          controller: _pageController,
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.data.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentPage = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return NewsArticleCard(
                              pageHeader:
                                  controller.data[index].pageHeader ?? '',
                              postImage: controller.data[index].postImage ?? '',
                              titleContent:
                                  controller.data[index].titleContent ?? '',
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PageThree(
                                      pageHeader:
                                          controller.data[index].pageHeader ??
                                              '',
                                      postImage:
                                          controller.data[index].postImage ??
                                              '',
                                      titleContent:
                                          controller.data[index].titleContent ??
                                              '',
                                      imageContent:
                                          controller.data[index].imageContent ??
                                              '',
                                      mainContent:
                                          controller.data[index].mainContent ??
                                              '',
                                      contentParagraph: controller
                                              .data[index].contentParagraph ??
                                          '',
                                      authorImage:
                                          controller.data[index].authorImage ??
                                              '',
                                      authorName:
                                          controller.data[index].authorName ??
                                              '',
                                      datePublished: controller
                                              .data[index].datePublished ??
                                          '',
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                    // Animated Dot Indicators
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.data.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 8),
                          height: 8,
                          width: _currentPage == index ? 20 : 8,
                          decoration: BoxDecoration(
                            color: _currentPage == index
                                ? const Color.fromARGB(255, 23, 13, 165)
                                : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
            const MctvFooter(),
          ],
        ),
      ),
    );
  }
}

// Section Title Banner
class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({Key? key, required this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 4),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(255, 23, 13, 165),
        ),
      ),
    );
  }
}

// Reusable News Card (Clickable image triggers onPressed)
class NewsArticleCard extends StatelessWidget {
  final String pageHeader;
  final String postImage;
  final String titleContent;
  final VoidCallback? onPressed;

  const NewsArticleCard({
    Key? key,
    required this.pageHeader,
    required this.postImage,
    required this.titleContent,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          Card(
            child: Container(
              color: Colors.black,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      pageHeader,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Clickable Image of Data
          Card(
            clipBehavior:
                Clip.antiAlias, // Keeps ripple effect inside card corners
            child: InkWell(
              onTap: onPressed,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Image.network(
                      "${AppLink.imageststatic}/$postImage",
                      height: 300,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 10),
          Card(
            child: Container(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      parseHtmlToText(titleContent),
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String parseHtmlToText(String htmlString) {
  final document = html_parser.parse(htmlString);
  String parsedString = document.body?.text ?? '';
  return parsedString.replaceAll('\u00A0', ' ').trim();
}

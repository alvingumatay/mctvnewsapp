class HomePageModel {
  String? newsId9;
  String? newsId2;
  String? newsId6;
  String? newsId13;
  String? pageHeader;
  String? pageLink;
  String? postImage;
  String? titleContent;
  String? imageContent;
  String? mainContent;
  String? contentParagraph;
  String? authorImage;
  String? authorName;
  String? aboutAuthor;
  String? datePublished;

  HomePageModel(
      {this.newsId9,
      this.newsId2,
      this.newsId6,
      this.newsId13,
      this.pageHeader,
      this.pageLink,
      this.postImage,
      this.titleContent,
      this.imageContent,
      this.mainContent,
      this.contentParagraph,
      this.authorImage,
      this.authorName,
      this.aboutAuthor,
      this.datePublished});

  HomePageModel.fromJson(Map<String, dynamic> json) {
    newsId9 = json['news_id9'];
    newsId2 = json['news_id2'];
    newsId6 = json['news_id6'];
    newsId13 = json['news_id13'];
    pageHeader = json['page_header'];
    pageLink = json['page_link'];
    postImage = json['post_image'];
    titleContent = json['title_content'];
    imageContent = json['image_content'];
    mainContent = json['main_content'];
    contentParagraph = json['content_paragraph'];
    authorImage = json['author_image'];
    authorName = json['author_name'];
    aboutAuthor = json['about_author'];
    datePublished = json['date_published'];
  }
}

class LocalNewsModel {
  String? newsId2;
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

  LocalNewsModel({
    this.newsId2,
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
    this.datePublished,
  });

  LocalNewsModel.fromJson(Map<String, dynamic> json) {
    newsId2 = json['news_id2']?.toString();
    pageHeader = json['page_header']?.toString();
    pageLink = json['page_link']?.toString();
    postImage = json['post_image']?.toString();
    titleContent = json['title_content']?.toString();
    imageContent = json['image_content']?.toString();
    mainContent = json['main_content']?.toString();
    contentParagraph = json['content_paragraph']?.toString();
    authorImage = json['author_image']?.toString();
    authorName = json['author_name']?.toString();
    aboutAuthor = json['about_author']?.toString();
    datePublished = json['date_published']?.toString();
  }
}

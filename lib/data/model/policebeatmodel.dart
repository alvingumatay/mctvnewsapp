class PoliceBeatModel {
  String? newsId6;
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

  PoliceBeatModel(
      {this.newsId6,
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

  PoliceBeatModel.fromJson(Map<String, dynamic> json) {
    newsId6 = json['news_id6'];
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

class VideoModel {
  final String thumbnail;
  final String url;
  final String title;

  VideoModel({
    required this.thumbnail,
    required this.url,
    required this.title,
  });

  // Factory constructor to create an object from JSON
  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      thumbnail: json['thumbnail'] ?? '',
      url: json['url'] ?? '',
      title: json['title'] ?? '',
    );
  }

  // Convert object to JSON
  Map<String, dynamic> toJson() {
    return {
      'thumbnail': thumbnail,
      'url': url,
      'title': title,
    };
  }
}

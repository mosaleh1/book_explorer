class Book {
  final String title;
  final List<String>? authors;
  final String? thumbnail;

  Book({
    required this.title,
    this.authors,
    this.thumbnail,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['volumeInfo']['title'],
      authors: json['volumeInfo']['authors'] != null
          ? List<String>.from(json['volumeInfo']['authors'])
          : [],
      thumbnail: json['volumeInfo']['imageLinks']?['thumbnail'],
    );
  }
}
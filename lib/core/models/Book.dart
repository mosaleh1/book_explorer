class Book {
  final String title;
  final List<String>? authors;
  final String? thumbnail;
  final String? description;
  final String? categories;
  final int? pageCount;
  final double? averageRating;
  final String? language;

  Book({
    required this.title,
    this.authors,
    this.thumbnail,
    this.description,
    this.categories,
    this.pageCount,
    this.averageRating,
    this.language,
  });

  // Helper to get a higher quality image if possible
  String? get highResThumbnail {
    if (thumbnail == null) return null;
    // Attempting to request a larger zoom level from Google Books API
    return thumbnail!.replaceAll('zoom=1', 'zoom=3');
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};
    return Book(
      title: volumeInfo['title'] ?? 'No Title',
      authors: volumeInfo['authors'] != null
          ? List<String>.from(volumeInfo['authors'])
          : [],
      thumbnail: volumeInfo['imageLinks']?['thumbnail'],
      description: volumeInfo['description'],
      categories: volumeInfo['categories'] != null
          ? List<String>.from(volumeInfo['categories']).join(', ')
          : null,
      pageCount: volumeInfo['pageCount'],
      averageRating: (volumeInfo['averageRating'] as num?)?.toDouble(),
      language: volumeInfo['language'],

    );
  }
}

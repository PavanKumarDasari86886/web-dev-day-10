class Book {
  final int id;
  final String title;
  final String author;
  final String category;
  final String description;
  final String image;
  final double rating;
  final int pages;
  final String language;
  final int publishedYear;
  final double price;
  final bool isFavorite;
  final double readingProgress;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.description,
    required this.image,
    required this.rating,
    required this.pages,
    required this.language,
    required this.publishedYear,
    required this.price,
    this.isFavorite = false,
    this.readingProgress = 0.0,
  });

  Book copyWith({
    int? id,
    String? title,
    String? author,
    String? category,
    String? description,
    String? image,
    double? rating,
    int? pages,
    String? language,
    int? publishedYear,
    double? price,
    bool? isFavorite,
    double? readingProgress,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      category: category ?? this.category,
      description: description ?? this.description,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      pages: pages ?? this.pages,
      language: language ?? this.language,
      publishedYear: publishedYear ?? this.publishedYear,
      price: price ?? this.price,
      isFavorite: isFavorite ?? this.isFavorite,
      readingProgress: readingProgress ?? this.readingProgress,
    );
  }
}

class Book {
  final String title;
  final List<String> authors;
  final int? coverId;

  Book({required this.title, required this.authors, this.coverId});

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      title: json['title'] ?? 'Título desconhecido',
      authors: json['author_name'] != null
          ? List<String>.from(json['author_name'])
          : ['Autor desconhecido'],
      coverId: json['cover_i'] as int?,
    );
  }

  String? get coverUrl {
    if (coverId != null) {
      return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
    }
    return null;
  }
}
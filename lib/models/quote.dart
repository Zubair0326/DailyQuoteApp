class Quote {
  final String text;
  final String author;
  final String id;
  bool isFavorite;

  Quote({
    required this.text,
    required this.author,
    required this.id,
    this.isFavorite = false,
  });

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(
      text: json['q'] ?? json['content'] ?? '',
      author: json['a'] ?? json['author'] ?? 'Unknown',
      id: json['_id'] ?? DateTime.now().millisecondsSinceEpoch.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'author': author,
      'id': id,
      'isFavorite': isFavorite,
    };
  }

  factory Quote.fromStorage(Map<String, dynamic> json) {
    return Quote(
      text: json['text'] ?? '',
      author: json['author'] ?? 'Unknown',
      id: json['id'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Quote copyWith({
    String? text,
    String? author,
    String? id,
    bool? isFavorite,
  }) {
    return Quote(
      text: text ?? this.text,
      author: author ?? this.author,
      id: id ?? this.id,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
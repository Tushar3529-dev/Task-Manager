class QuoteModel {
  const QuoteModel({required this.content, required this.author});

  final String content;
  final String author;

  factory QuoteModel.fromJson(Map<String, dynamic> json) {
    return QuoteModel(
      content: (json['content'] as String?)?.trim() ?? '',
      author: (json['author'] as String?)?.trim() ?? 'Unknown',
    );
  }
}

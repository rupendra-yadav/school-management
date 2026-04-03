class NoteModel {
  final int? id;
  final String title;
  final String content;
  final String color;
  final DateTime? createdAt;

  const NoteModel({
    this.id,
    required this.title,
    this.content = '',
    this.color = '#E3F2FD',
    this.createdAt,
  });

  NoteModel copyWith({
    String? title,
    String? content,
    String? color,
  }) {
    return NoteModel(
      id: id,
      title: title ?? this.title,
      content: content ?? this.content,
      color: color ?? this.color,
      createdAt: createdAt,
    );
  }
}

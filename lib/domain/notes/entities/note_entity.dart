class NoteEntity {
  final String uuid;
  final String title;
  final String content;

  NoteEntity({
    required this.uuid,
    required this.title,
    required this.content,
  });

  NoteEntity copyWith({String? title, String? content}) {
    return NoteEntity(
      uuid: uuid,
      title: title ?? this.title,
      content: content ?? this.content,
    );
  }
}

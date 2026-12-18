class Todo {
  final String id;
  final String title;
  final String note;
  final DateTime? due;
  final bool done;
  final DateTime createdAt;

  const Todo({
    required this.id,
    required this.title,
    this.note = '',
    this.due,
    this.done = false,
    required this.createdAt,
  });

  Todo copyWith({
    String? title,
    String? note,
    DateTime? due,
    bool clearDue = false,
    bool? done,
  }) {
    return Todo(
      id: id,
      title: title ?? this.title,
      note: note ?? this.note,
      due: clearDue ? null : (due ?? this.due),
      done: done ?? this.done,
      createdAt: createdAt,
    );
  }
}
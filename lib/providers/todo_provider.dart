import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/todo.dart';

class RemovedTodo {
  final Todo todo;
  final int index;

  const RemovedTodo(this.todo, this.index);
}

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  UnmodifiableListView<Todo> get todos => UnmodifiableListView(_todos);

  Todo? byId(String id) {
    for (final todo in _todos) {
      if (todo.id == id) return todo;
    }
    return null;
  }

  void add(String title, String note, DateTime? due) {
    _todos.insert(
      0,
      Todo(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        title: title,
        note: note,
        due: due,
        createdAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void toggle(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return;
    _todos[index] = _todos[index].copyWith(done: !_todos[index].done);
    notifyListeners();
  }

  void update(String id, String title, String note, DateTime? due) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return;
    _todos[index] = _todos[index].copyWith(
      title: title,
      note: note,
      due: due,
      clearDue: due == null,
    );
    notifyListeners();
  }

  RemovedTodo? remove(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    if (index < 0) return null;
    final todo = _todos.removeAt(index);
    notifyListeners();
    return RemovedTodo(todo, index);
  }

  void restore(Todo todo, int index) {
    final safeIndex = index.clamp(0, _todos.length);
    _todos.insert(safeIndex, todo);
    notifyListeners();
  }
}

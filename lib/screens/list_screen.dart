import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/theme_provider.dart';
import '../providers/todo_provider.dart';
import '../widgets/todo_tile.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  void _delete(BuildContext context, String id) {
    final provider = context.read<TodoProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final removed = provider.remove(id);
    if (removed == null) return;
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: const Text('Todo deleted'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => provider.restore(removed.todo, removed.index),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final todos = context.watch<TodoProvider>().todos;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final newMode = isDark ? ThemeMode.light : ThemeMode.dark;
    final themeIcon = isDark ? Icons.light_mode : Icons.dark_mode;

    Widget body;
    if (todos.isEmpty) {
      body = const _EmptyState(key: ValueKey('empty'));
    } else {
      body = ListView.builder(
        key: const ValueKey('list'),
        padding: const EdgeInsets.only(top: 8, bottom: 96),
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final todo = todos[index];
          return TodoTile(
            key: ValueKey(todo.id),
            todo: todo,
            onToggle: () => context.read<TodoProvider>().toggle(todo.id),
            onOpen: () => context.push('/todo/${todo.id}'),
            onDelete: () => _delete(context, todo.id),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todos'),
        actions: [
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: () => context.read<ThemeProvider>().setMode(newMode),
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) => RotationTransition(
                turns: animation,
                child: FadeTransition(opacity: animation, child: child),
              ),
              child: Icon(themeIcon, key: ValueKey(isDark)),
            ),
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: body,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/todo/new'),
        icon: const Icon(Icons.add),
        label: const Text('Add todo'),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.checklist_rounded, size: 72, color: scheme.primary),
          const SizedBox(height: 12),
          Text('No todos yet.', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => context.push('/todo/new'),
            child: const Text('Add your first todo'),
          ),
        ],
      ),
    );
  }
}
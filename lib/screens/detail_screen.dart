import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/todo.dart';
import '../providers/todo_provider.dart';

class DetailScreen extends StatefulWidget {
  final String? id; // null means a new todo
  const DetailScreen({super.key, this.id});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final _title = TextEditingController();
  final _note = TextEditingController();
  DateTime? _due;
  Todo? _todo;
  bool _notFound = false;

  @override
  void initState() {
    super.initState();
    if (widget.id != null) {
      _todo = context.read<TodoProvider>().byId(widget.id!);
      if (_todo == null) {
        _notFound = true;
      } else {
        _title.text = _todo!.title;
        _note.text = _todo!.note;
        _due = _todo!.due;
      }
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _due ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) setState(() => _due = picked);
  }

  void _save() {
    final provider = context.read<TodoProvider>();
    final title = _title.text.trim();
    final note = _note.text.trim();
    if (_todo == null) {
      provider.add(title, note, _due);
    } else {
      provider.update(_todo!.id, title, note, _due);
    }
    context.pop();
  }

  void _delete() {
    final provider = context.read<TodoProvider>();
    final messenger = ScaffoldMessenger.of(context);
    final removed = provider.remove(_todo!.id);
    context.pop();
    if (removed == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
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
    if (_notFound) {
      return Scaffold(
        appBar: AppBar(title: const Text('Todo')),
        body: const Center(child: Text('Todo not found')),
      );
    }

    final dateLabel = _due == null
        ? 'Set due date'
        : MaterialLocalizations.of(context).formatMediumDate(_due!);

    return Scaffold(
      appBar: AppBar(title: Text(_todo == null ? 'New todo' : 'Edit todo')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _title,
            autofocus: _todo == null,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Title *'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _note,
            maxLines: 3,
            decoration: const InputDecoration(labelText: 'Note (optional)'),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              OutlinedButton.icon(
                onPressed: _pickDate,
                icon: const Icon(Icons.calendar_today),
                label: Text(dateLabel),
              ),
              if (_due != null)
                IconButton(
                  tooltip: 'Clear date',
                  icon: const Icon(Icons.clear),
                  onPressed: () => setState(() => _due = null),
                ),
            ],
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _title.text.trim().isEmpty ? null : _save,
            child: const Text('Save'),
          ),
          if (_todo != null) ...[
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _delete,
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: const Text('Delete'),
            ),
          ],
        ],
      ),
    );
  }
}
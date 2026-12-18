import 'package:flutter/material.dart';

import '../models/todo.dart';

class TodoTile extends StatefulWidget {
  final Todo todo;
  final VoidCallback onToggle;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  const TodoTile({
    super.key,
    required this.todo,
    required this.onToggle,
    required this.onOpen,
    required this.onDelete,
  });

  @override
  State<TodoTile> createState() => _TodoTileState();
}

class _TodoTileState extends State<TodoTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curve;
  bool _removing = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _curve = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _animateOut() async {
    if (_removing) return;
    _removing = true;
    await _controller.reverse();
    if (mounted) widget.onDelete();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final todo = widget.todo;
    final baseStyle = Theme.of(context).textTheme.bodyLarge!;

    TextDecoration decoration = TextDecoration.none;
    Color textColor = scheme.onSurface;
    if (todo.done) {
      decoration = TextDecoration.lineThrough;
      textColor = scheme.onSurface.withAlpha(120);
    }

    Widget? subtitle;
    final due = todo.due;
    if (due != null) {
      subtitle = Text(MaterialLocalizations.of(context).formatMediumDate(due));
    }

    return SizeTransition(
      sizeFactor: _curve,
      child: FadeTransition(
        opacity: _curve,
        child: Dismissible(
          key: ValueKey('dismiss-${todo.id}'),
          direction: DismissDirection.endToStart,
          onDismissed: (_) => widget.onDelete(),
          background: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            padding: const EdgeInsets.only(right: 24),
            alignment: Alignment.centerRight,
            decoration: BoxDecoration(
              color: scheme.errorContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(Icons.delete_outline, color: scheme.onErrorContainer),
          ),
          child: Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: ListTile(
              onTap: widget.onOpen,
              leading: Checkbox(
                value: todo.done,
                onChanged: (_) => widget.onToggle(),
              ),
              title: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: baseStyle.copyWith(
                  decoration: decoration,
                  color: textColor,
                ),
                child: Text(todo.title),
              ),
              subtitle: subtitle,
              trailing: IconButton(
                tooltip: 'Delete',
                icon: const Icon(Icons.delete_outline),
                onPressed: _animateOut,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
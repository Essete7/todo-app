import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screens/detail_screen.dart';
import 'screens/list_screen.dart';

CustomTransitionPage<void> _page(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 350),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.08, 0),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _page(state, const ListScreen()),
    ),
    GoRoute(
      path: '/todo/new',
      pageBuilder: (context, state) => _page(state, const DetailScreen()),
    ),
    GoRoute(
      path: '/todo/:id',
      pageBuilder: (context, state) =>
          _page(state, DetailScreen(id: state.pathParameters['id'])),
    ),
  ],
);
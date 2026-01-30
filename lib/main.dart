import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screens/home_screen.dart';
import 'screens/muscle_detail_screen.dart';
import 'screens/log_workout_screen.dart';

void main() {
  runApp(const LockedInApp());
}

class LockedInApp extends StatelessWidget {
  const LockedInApp({super.key});

  @override
  Widget build(BuildContext context) {
    final GoRouter router = GoRouter(
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/muscle/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            return MuscleDetailScreen(muscleId: id);
          },
        ),
        GoRoute(
          path: '/log',
          builder: (context, state) => const LogWorkoutScreen(),
        ),
      ],
    );

    return MaterialApp.router(
      title: 'LockedIn',
      routerConfig: router,
      theme: ThemeData(useMaterial3: true),
    );
  }
}

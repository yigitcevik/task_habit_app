import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'scaffold_with_nav_bar.dart';
import '../../features/splash/presentation/splash_view.dart';
import '../../features/tasks/presentation/views/task_list_view.dart';
import '../../features/tasks/presentation/views/task_form_view.dart';
import '../../features/tasks/data/models/task_model.dart';
import '../../features/habits/presentation/views/habit_list_view.dart';
import '../../features/habits/presentation/views/habit_form_view.dart';
import '../../features/habits/data/models/habit_model.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashView(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return ScaffoldWithNavBar(child: child);
        },
        routes: [
          GoRoute(
            path: '/tasks',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: TaskListView(),
            ),
          ),
          GoRoute(
            path: '/habits',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HabitListView(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/task-form',
        builder: (context, state) {
          final taskToEdit = state.extra as TaskModel?;
          return TaskFormView(taskToEdit: taskToEdit);
        },
      ),
      GoRoute(
        path: '/habit-form',
        builder: (context, state) {
          final habitToEdit = state.extra as HabitModel?;
          return HabitFormView(habitToEdit: habitToEdit);
        },
      ),
    ],
  );
});

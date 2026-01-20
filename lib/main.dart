import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_provider.dart';
import 'core/constants/app_constants.dart';
import 'core/utils/data_seeder.dart';
import 'features/tasks/data/models/task_model.dart';
import 'features/habits/data/models/habit_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initializeDateFormatting('tr_TR', null);

  await Hive.initFlutter();

  if (!Hive.isAdapterRegistered(0)) Hive.registerAdapter(TaskPriorityAdapter());
  if (!Hive.isAdapterRegistered(1)) Hive.registerAdapter(TaskModelAdapter());
  if (!Hive.isAdapterRegistered(3)) Hive.registerAdapter(HabitModelAdapter());

  await Hive.openBox('settings');
  await Hive.openBox<TaskModel>(AppConstants.taskBoxName);
  await Hive.openBox<HabitModel>(AppConstants.habitBoxName);

  await DataSeeder.seed();

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Task & Habit Tracker',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}

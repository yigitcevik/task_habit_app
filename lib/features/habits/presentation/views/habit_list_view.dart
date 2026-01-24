import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/theme_toggle_button.dart';
import '../../../../core/widgets/custom_error_widget.dart';
import '../../../../core/widgets/custom_empty_state.dart';
import '../providers/habit_providers.dart';
import '../widgets/habit_tile.dart';

class HabitListView extends ConsumerWidget {
  const HabitListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final habitState = ref.watch(habitNotifierProvider);
    final habits = List.of(habitState.habits)
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return Scaffold(
      body: Column(
        children: [
          const _HeaderWithDate(),
          if (habitState.status == HabitStateStatus.loading)
            const LinearProgressIndicator(
              minHeight: 3,
              color: AppColors.secondary,
              backgroundColor: AppColors.transparent,
            ),
          if (habitState.status == HabitStateStatus.error)
            CustomErrorWidget(
              errorMessage: habitState.errorMessage ?? AppStrings.error,
              onRetry: () => ref.read(habitNotifierProvider.notifier).retry(),
            ),
          Expanded(
            child: habits.isEmpty
                ? (habitState.status == HabitStateStatus.loading
                    ? const Center(
                        child:
                            CircularProgressIndicator(color: AppColors.primary))
                    : const CustomEmptyState(
                        message: AppStrings.habitEmptyState,
                        icon: Icons.emoji_events_outlined,
                      ))
                : ListView.builder(
                    padding: const EdgeInsets.only(
                        top: AppDimens.p16, bottom: AppDimens.listBottomPad),
                    itemCount: habits.length,
                    itemBuilder: (context, index) {
                      return HabitTile(habit: habits[index]);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/habit-form'),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.white),
      ),
    );
  }
}

class _HeaderWithDate extends ConsumerWidget {
  const _HeaderWithDate();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dateStr =
        DateFormat('d MMMM EEEE', 'tr_TR').format(DateTime.now()).toUpperCase();

    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + AppDimens.headerTopPad,
        left: AppDimens.p20,
        right: AppDimens.p20,
        bottom: AppDimens.headerBottomPad,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.2),
            blurRadius: AppDimens.r16,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                dateStr,
                style: TextStyle(
                  fontSize: AppDimens.fontSmall,
                  color: AppColors.white.withOpacity(0.7),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                AppStrings.habitsTitle,
                style: TextStyle(
                  fontSize: AppDimens.fontHeader,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                  height: 1.1,
                ),
              ),
            ],
          ),
          const ThemeToggleButton(),
        ],
      ),
    );
  }
}

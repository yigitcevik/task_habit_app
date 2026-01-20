import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/dismiss_background.dart';
import '../../data/models/habit_model.dart';
import '../providers/habit_providers.dart';

class HabitTile extends ConsumerWidget {
  final HabitModel habit;

  const HabitTile({super.key, required this.habit});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isCompletedToday = habit.isCompletedToday;
    final double progress = (habit.streak / habit.targetDays).clamp(0.0, 1.0);

    final statusColor =
        isCompletedToday ? AppColors.success : AppColors.warning;

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.p16, vertical: AppDimens.p8),
      child: Dismissible(
        key: ValueKey(habit.id),
        direction: DismissDirection.endToStart,
        background: const DismissBackground(),
        onDismissed: (_) {
          ref.read(habitNotifierProvider.notifier).deleteHabit(habit.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  "${habit.title} ${AppStrings.habitDeleted.toLowerCase()}"),
              behavior: SnackBarBehavior.floating,
              duration: const Duration(seconds: 2),
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(AppDimens.r12),
            border: Border(
              left: BorderSide(color: statusColor, width: 5),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowLow,
                blurRadius: AppDimens.r8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Theme(
            data:
                Theme.of(context).copyWith(dividerColor: AppColors.transparent),
            child: ExpansionTile(
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: AppDimens.p12),
              childrenPadding: const EdgeInsets.fromLTRB(
                  AppDimens.p16, 0, AppDimens.p16, AppDimens.p16),
              leading: GestureDetector(
                onTap: () {
                  ref
                      .read(habitNotifierProvider.notifier)
                      .toggleHabit(habit.id);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: AppDimens.iconLarge,
                  height: AppDimens.iconLarge,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompletedToday
                        ? AppColors.success
                        : AppColors.transparent,
                    border: Border.all(
                      color: isCompletedToday
                          ? AppColors.success
                          : AppColors.iconGrey,
                      width: AppDimens.strokeWidth,
                    ),
                  ),
                  child: isCompletedToday
                      ? const Icon(Icons.check,
                          size: 18, color: AppColors.white)
                      : null,
                ),
              ),
              title: Text(
                habit.title,
                style: TextStyle(
                  fontSize: AppDimens.fontLarge,
                  fontWeight: FontWeight.w600,
                  decoration:
                      isCompletedToday ? TextDecoration.lineThrough : null,
                  color: isCompletedToday
                      ? theme.disabledColor
                      : theme.textTheme.bodyLarge?.color,
                ),
              ),
              subtitle: Text(
                "${habit.streak} / ${habit.targetDays} ${AppStrings.day.toLowerCase()}",
                style: TextStyle(
                  fontSize: AppDimens.fontSmall,
                  color: theme.disabledColor,
                ),
              ),
              iconColor: AppColors.iconGrey,
              collapsedIconColor: AppColors.iconGrey,
              children: [
                const SizedBox(height: AppDimens.p8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppDimens.r8),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: AppDimens.progressHeight,
                        backgroundColor: AppColors.borderLight,
                        valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                      ),
                    ),
                    const SizedBox(height: AppDimens.p8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isCompletedToday
                              ? AppStrings.habitCompletedToday
                              : AppStrings.habitNotCompleted,
                          style: TextStyle(
                            fontSize: AppDimens.fontSmall,
                            fontWeight: FontWeight.bold,
                            color: statusColor,
                          ),
                        ),
                        Text(
                          "%${(progress * 100).toInt()} ${AppStrings.filterCompleted}",
                          style: TextStyle(
                            fontSize: AppDimens.fontSmall,
                            color: theme.disabledColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppDimens.p16),
                    const Divider(height: 1),
                    const SizedBox(height: AppDimens.p8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () =>
                            context.push('/habit-form', extra: habit),
                        icon: const Icon(Icons.edit_outlined,
                            size: AppDimens.iconSmall),
                        label: const Text(AppStrings.editHabit),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

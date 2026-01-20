import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/dismiss_background.dart';
import '../../data/models/task_model.dart';
import '../providers/task_notifier.dart';

class TaskTile extends ConsumerWidget {
  final TaskModel task;

  const TaskTile({super.key, required this.task});

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return AppColors.priorityHigh;
      case TaskPriority.medium:
        return AppColors.priorityMedium;
      case TaskPriority.low:
        return AppColors.priorityLow;
    }
  }

  String _getPriorityText(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return "Yüksek Öncelik";
      case TaskPriority.medium:
        return "Orta Öncelik";
      case TaskPriority.low:
        return "Düşük Öncelik";
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isCompleted = task.isCompleted;

    final dateStr = task.dueDate != null
        ? DateFormat('d MMMM yyyy, EEEE', 'tr_TR').format(task.dueDate!)
        : null;

    return Padding(
      padding: const EdgeInsets.symmetric(
          horizontal: AppDimens.p16, vertical: AppDimens.p8),
      child: Dismissible(
        key: ValueKey(task.id),
        direction: DismissDirection.endToStart,
        background: const DismissBackground(),
        onDismissed: (direction) {
          ref.read(taskNotifierProvider.notifier).deleteTask(task.id);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  "${task.title} ${AppStrings.delete.toLowerCase()}ldi"),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(AppDimens.r12),
            border: Border(
              left: BorderSide(
                color: _getPriorityColor(task.priority),
                width:
                    5,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadowLow,
                blurRadius: AppDimens.r8,
                offset: const Offset(0, 4),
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
                  ref.read(taskNotifierProvider.notifier).toggleTask(task.id);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: AppDimens.iconLarge,
                  height: AppDimens.iconLarge,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isCompleted
                        ? AppColors.success
                        : AppColors.transparent,
                    border: Border.all(
                      color:
                          isCompleted ? AppColors.success : AppColors.iconGrey,
                      width: AppDimens.strokeWidth,
                    ),
                  ),
                  child: isCompleted
                      ? const Icon(Icons.check,
                          size: 18, color: AppColors.white)
                      : null,
                ),
              ),
              title: Text(
                task.title,
                style: TextStyle(
                  fontSize: AppDimens.fontLarge,
                  fontWeight: FontWeight.w600,
                  decoration: isCompleted ? TextDecoration.lineThrough : null,
                  decorationColor: theme.disabledColor,
                  color: isCompleted
                      ? theme.disabledColor
                      : theme.textTheme.bodyLarge?.color,
                ),
              ),
              subtitle: task.dueDate != null
                  ? Padding(
                      padding: const EdgeInsets.only(top: AppDimens.p4),
                      child: Text(
                        DateFormat('d MMM', 'tr_TR').format(task.dueDate!),
                        style: TextStyle(
                          fontSize: AppDimens.fontSmall,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    )
                  : null,
              iconColor: AppColors.iconGrey,
              collapsedIconColor: AppColors.iconGrey,
              children: [
                const SizedBox(height: AppDimens.p8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (task.description != null &&
                        task.description!.isNotEmpty) ...[
                      const Text(
                        "${AppStrings.taskDescLabel}:",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: AppDimens.fontSmall),
                      ),
                      const SizedBox(height: AppDimens.p4),
                      Text(
                        task.description!,
                        style: TextStyle(
                            fontSize: AppDimens.fontBody,
                            color: theme.textTheme.bodyMedium?.color
                                ?.withOpacity(0.8)),
                      ),
                      const SizedBox(height: AppDimens.p12),
                    ],
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (dateStr != null)
                          Row(
                            children: [
                              const Icon(Icons.calendar_month,
                                  size: AppDimens.iconSmall,
                                  color: AppColors.iconGrey),
                              const SizedBox(width: AppDimens.p4),
                              Text(dateStr,
                                  style: const TextStyle(
                                      fontSize: AppDimens.fontSmall,
                                      color: AppColors.iconGrey)),
                            ],
                          ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: AppDimens.p8, vertical: AppDimens.p4),
                          decoration: BoxDecoration(
                            color: _getPriorityColor(task.priority)
                                .withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppDimens.r8),
                          ),
                          child: Text(
                            _getPriorityText(task.priority),
                            style: TextStyle(
                              fontSize: AppDimens.fontXS,
                              fontWeight: FontWeight.bold,
                              color: _getPriorityColor(task.priority),
                            ),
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
                            context.push('/task-form', extra: task),
                        icon: const Icon(Icons.edit_outlined,
                            size: AppDimens.iconSmall),
                        label: const Text(AppStrings.editTask),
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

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
import '../providers/task_notifier.dart';
import '../providers/task_filter_providers.dart';
import '../widgets/task_tile.dart';

class TaskListView extends ConsumerWidget {
  const TaskListView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskState = ref.watch(taskNotifierProvider);
    final tasks = ref.watch(filteredTaskListProvider);

    return Scaffold(
      body: Column(
        children: [
          const _HeaderWithSearch(),
          if (taskState.status == TaskStateStatus.loading)
            const LinearProgressIndicator(
              minHeight: 3,
              color: AppColors.secondary,
              backgroundColor: AppColors.transparent,
            ),
          if (taskState.status == TaskStateStatus.error)
            CustomErrorWidget(
              errorMessage: taskState.errorMessage ?? AppStrings.error,
              onRetry: () => ref.read(taskNotifierProvider.notifier).retry(),
            ),
          const SizedBox(height: AppDimens.p12),
          const _FilterSection(),
          const SizedBox(height: AppDimens.p8),
          Expanded(
            child: tasks.isEmpty
                ? (taskState.status == TaskStateStatus.loading
                    ? const Center(
                        child:
                            CircularProgressIndicator(color: AppColors.primary))
                    : const CustomEmptyState(
                        message: AppStrings.taskEmptyState,
                        icon: Icons.assignment_add,
                      ))
                : ListView.builder(
                    padding: const EdgeInsets.only(
                        top: 0, bottom: AppDimens.listBottomPad),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return TaskTile(task: task);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.push('/task-form'),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: AppColors.white),
      ),
    );
  }
}

class _HeaderWithSearch extends ConsumerWidget {
  const _HeaderWithSearch();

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
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
                    AppStrings.tasksTitle,
                    style: TextStyle(
                        fontSize: AppDimens.fontHeader,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                        height: 1.1),
                  ),
                ],
              ),
              const ThemeToggleButton(),
            ],
          ),
          const SizedBox(height: AppDimens.p24),
          TextField(
            onChanged: (value) =>
                ref.read(searchQueryProvider.notifier).state = value,
            style: const TextStyle(
                color: AppColors.white, fontSize: AppDimens.fontBody),
            cursorColor: AppColors.white,
            decoration: InputDecoration(
              hintText: AppStrings.searchHint,
              hintStyle: TextStyle(
                  color: AppColors.white.withOpacity(0.6),
                  fontSize: AppDimens.fontBody),
              prefixIcon: Icon(Icons.search,
                  color: AppColors.white.withOpacity(0.6),
                  size: AppDimens.iconStandard),
              filled: true,
              fillColor: AppColors.white.withOpacity(0.15),
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimens.r16),
                  borderSide: BorderSide.none),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: AppDimens.p16),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterSection extends ConsumerWidget {
  const _FilterSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentFilter = ref.watch(filterStatusProvider);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.p20),
      child: Row(
        children: [
          _buildFilterChip(
              context, ref, currentFilter, TaskFilterStatus.all, AppStrings.filterAll),
          const SizedBox(width: AppDimens.p12),
          _buildFilterChip(
              context, ref, currentFilter, TaskFilterStatus.active, AppStrings.filterActive),
          const SizedBox(width: AppDimens.p12),
          _buildFilterChip(context, ref, currentFilter,
              TaskFilterStatus.completed, AppStrings.filterCompleted),
        ],
      ),
    );
  }

  Widget _buildFilterChip(BuildContext context, WidgetRef ref,
      TaskFilterStatus current, TaskFilterStatus target, String label) {
    final isSelected = current == target;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: () => ref.read(filterStatusProvider.notifier).state = target,
      borderRadius: BorderRadius.circular(AppDimens.r20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
            horizontal: AppDimens.p24, vertical: AppDimens.p10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary
              : (isDark ? theme.cardColor : AppColors.white),
          borderRadius: BorderRadius.circular(AppDimens.r20),
          border: Border.all(
            color: isSelected
                ? AppColors.transparent
                : (isDark ? AppColors.transparent : AppColors.borderLight),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                      color: AppColors.primary.withOpacity(0.3),
                      blurRadius: AppDimens.r8,
                      offset: const Offset(0, 4))
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? AppColors.white : AppColors.textSecondary,
            fontWeight: FontWeight.bold,
            fontSize: AppDimens.fontMedium,
          ),
        ),
      ),
    );
  }
}

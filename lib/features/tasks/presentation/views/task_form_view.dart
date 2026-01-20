import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/task_model.dart';
import '../providers/task_notifier.dart';

class TaskFormView extends ConsumerStatefulWidget {
  final TaskModel? taskToEdit;

  const TaskFormView({super.key, this.taskToEdit});

  @override
  ConsumerState<TaskFormView> createState() => _TaskFormViewState();
}

class _TaskFormViewState extends ConsumerState<TaskFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TaskPriority _selectedPriority;
  DateTime? _selectedDate;

  @override
  void initState() {
    super.initState();
    final task = widget.taskToEdit;
    _titleController = TextEditingController(text: task?.title ?? '');
    _descController = TextEditingController(text: task?.description ?? '');
    _selectedPriority = task?.priority ?? TaskPriority.medium;
    _selectedDate = task?.dueDate;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _saveTask() {
    if (_formKey.currentState!.validate()) {
      if (widget.taskToEdit == null) {
        ref.read(taskNotifierProvider.notifier).addTask(
              title: _titleController.text,
              description: _descController.text,
              priority: _selectedPriority,
              dueDate: _selectedDate,
            );
      } else {
        final updatedTask = widget.taskToEdit!.copyWith(
          title: _titleController.text,
          description: _descController.text,
          priority: _selectedPriority,
          dueDate: _selectedDate,
        );
        ref.read(taskNotifierProvider.notifier).updateTaskDetails(updatedTask);
      }
      context.pop();
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.white,
              onSurface: AppColors.black,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.taskToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? AppStrings.editTask : AppStrings.newTask),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.p20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                style: const TextStyle(fontSize: AppDimens.fontLarge),
                decoration: const InputDecoration(
                  labelText: AppStrings.taskTitleLabel,
                  prefixIcon: Icon(Icons.title, size: AppDimens.iconStandard),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? AppStrings.taskTitleLabelValidate
                    : null,
              ),
              const SizedBox(height: AppDimens.p16),
              TextFormField(
                controller: _descController,
                style: const TextStyle(fontSize: AppDimens.fontBody),
                decoration: const InputDecoration(
                  labelText: AppStrings.taskDescLabel,
                  prefixIcon: Icon(Icons.description_outlined,
                      size: AppDimens.iconStandard),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: AppDimens.p16),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<TaskPriority>(
                      value: _selectedPriority,
                      decoration: const InputDecoration(
                        labelText: AppStrings.taskPriorityLabel,
                        prefixIcon: Icon(Icons.flag_outlined,
                            size: AppDimens.iconStandard),
                      ),
                      items: TaskPriority.values.map((priority) {
                        return DropdownMenuItem(
                          value: priority,
                          child: Text(
                            priority.name.toUpperCase(),
                            style:
                                const TextStyle(fontSize: AppDimens.fontBody),
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null)
                          setState(() => _selectedPriority = val);
                      },
                    ),
                  ),
                  const SizedBox(width: AppDimens.p16),
                  Expanded(
                    child: InkWell(
                      onTap: _pickDate,
                      borderRadius: BorderRadius.circular(AppDimens.r12),
                      child: InputDecorator(
                        decoration: const InputDecoration(
                          labelText: AppStrings.taskDateLabel,
                          prefixIcon: Icon(Icons.calendar_today,
                              size: AppDimens.iconStandard),
                        ),
                        child: Text(
                          _selectedDate == null
                              ? AppStrings.taskDateNotSelected
                              : DateFormat('dd/MM/yyyy').format(_selectedDate!),
                          style: TextStyle(
                            fontSize: AppDimens.fontBody,
                            color: _selectedDate == null
                                ? AppColors.textSecondary
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppDimens.p32),
              FilledButton.icon(
                onPressed: _saveTask,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: AppDimens.p16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimens.r12)),
                ),
                icon: const Icon(Icons.save, size: AppDimens.iconStandard),
                label: Text(
                  isEditing ? AppStrings.saveChanges : AppStrings.createTask,
                  style: const TextStyle(
                      fontSize: AppDimens.fontLarge,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

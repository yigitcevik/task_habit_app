import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../data/models/habit_model.dart';
import '../providers/habit_providers.dart';

class HabitFormView extends ConsumerStatefulWidget {
  final HabitModel? habitToEdit;

  const HabitFormView({super.key, this.habitToEdit});

  @override
  ConsumerState<HabitFormView> createState() => _HabitFormViewState();
}

class _HabitFormViewState extends ConsumerState<HabitFormView> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late int _targetDays;

  @override
  void initState() {
    super.initState();
    final habit = widget.habitToEdit;
    _titleController = TextEditingController(text: habit?.title ?? '');
    _targetDays = habit?.targetDays ?? 21;
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _saveHabit() {
    if (_formKey.currentState!.validate()) {
      if (widget.habitToEdit == null) {
        ref.read(habitNotifierProvider.notifier).addHabit(
              _titleController.text,
              _targetDays,
            );
      } else {
        final updatedHabit = widget.habitToEdit!.copyWith(
          title: _titleController.text,
          targetDays: _targetDays,
        );
        ref
            .read(habitNotifierProvider.notifier)
            .updateHabitDetails(updatedHabit);
      }
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.habitToEdit != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? AppStrings.editHabit : AppStrings.newHabit),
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
                  labelText: AppStrings.habitTitleLabel,
                  hintText: AppStrings.habitHint,
                  prefixIcon: Icon(Icons.edit, size: AppDimens.iconStandard),
                ),
                validator: (value) => (value == null || value.trim().isEmpty)
                    ? AppStrings.taskTitleLabelValidate
                    : null,
              ),
              const SizedBox(height: AppDimens.p24),
              const Text(
                AppStrings.habitTargetLabel,
                style: TextStyle(
                    fontSize: AppDimens.fontMedium,
                    fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: AppDimens.p8),
              Row(
                children: [
                  Expanded(
                    child: Slider(
                      value: _targetDays.toDouble(),
                      min: 7,
                      max: 365,
                      divisions: 358,
                      label: '$_targetDays',
                      activeColor: AppColors.primary,
                      onChanged: (val) {
                        setState(() => _targetDays = val.toInt());
                      },
                    ),
                  ),
                  Container(
                    width: 60,
                    alignment: Alignment.center,
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "$_targetDays",
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: AppDimens.fontLarge,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                AppStrings.habitMotivation,
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: AppDimens.p32),
              FilledButton.icon(
                onPressed: _saveHabit,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: AppDimens.p16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimens.r12)),
                ),
                icon: const Icon(Icons.save, size: AppDimens.iconStandard),
                label: Text(
                  isEditing ? AppStrings.saveChanges : AppStrings.startHabit,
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

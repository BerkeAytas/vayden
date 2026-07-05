import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/task.dart';
import '../providers/task_providers.dart';
import '../../../../styles/app_colors.dart';
import '../../../../styles/app_spacing.dart';
import '../../../../styles/app_text_styles.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/primary_text_field.dart';

class TaskDialog extends ConsumerStatefulWidget {
  final Task? task;
  final VoidCallback? onSubmit;

  const TaskDialog({
    super.key,
    this.task,
    this.onSubmit,
  });

  @override
  ConsumerState<TaskDialog> createState() => _TaskDialogState();
}

class _TaskDialogState extends ConsumerState<TaskDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TimeOfDay? _selectedTime;

  bool get _isEditMode => widget.task != null;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    if (widget.task?.time != null) {
      final parts = widget.task!.time!.split(':');
      _selectedTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    } else {
      _selectedTime = null;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        _isEditMode ? 'Edit Task' : 'Add Task',
        style: AppTextStyles.headingSmall,
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PrimaryTextField(
              label: 'Task Title',
              hintText: 'Enter task title',
              isRequired: true,
              controller: _titleController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a task title';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            PrimaryTextField(
              label: 'Description',
              hintText: 'Add description',
              controller: _descriptionController,
              maxLines: 3,
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedTime != null ? 'Time: ${_selectedTime!.format(context)}' : 'No time selected',
                    style: AppTextStyles.bodyMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: _selectTime,
                  icon: const Icon(Icons.access_time_outlined, size: 20),
                  label: Text(
                    _selectedTime != null ? 'Change' : 'Add Time',
                    style: AppTextStyles.buttonMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        AppButton(
          text: 'Cancel',
          type: AppButtonType.text,
          onPressed: () => Navigator.pop(context),
        ),
        AppButton(
          text: _isEditMode ? 'Update' : 'Add',
          onPressed: _submit,
        ),
      ],
    );
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final task = Task(
        id: widget.task?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        description: _descriptionController.text.isEmpty ? null : _descriptionController.text,
        isCompleted: widget.task?.isCompleted ?? false,
        date: widget.task?.date ?? DateTime.now(),
        time: _selectedTime != null ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}' : null,
      );

      if (_isEditMode) {
        await ref.read(taskNotifierProvider.notifier).updateTask(task);
      } else {
        await ref.read(taskNotifierProvider.notifier).addTask(task);
      }

      widget.onSubmit?.call();
      if (mounted) Navigator.pop(context);
    }
  }
}

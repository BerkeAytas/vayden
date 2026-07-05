import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vayden/features/planner/domain/entities/task.dart';
import 'package:vayden/features/planner/presentation/providers/task_providers.dart';
import 'package:vayden/features/planner/presentation/widgets/task_card.dart';
import 'package:vayden/features/planner/presentation/widgets/task_dialog.dart';
import '../../../../styles/app_colors.dart';
import '../../../../styles/app_spacing.dart';
import '../../../../styles/app_text_styles.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/empty_state.dart';

class PlannerPage extends ConsumerWidget {
  const PlannerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksForDateProvider);
    final selectedDate = ref.watch(selectedDateProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Planner',
          style: AppTextStyles.headingMedium,
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton.icon(
                  onPressed: () {
                    final newDate = DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      selectedDate.day - 1,
                    );
                    ref.read(selectedDateProvider.notifier).state = newDate;
                  },
                  icon: const Icon(Icons.chevron_left, size: 20),
                  label: Text('Previous', style: AppTextStyles.bodyMedium),
                ),
                Text(
                  _formatDate(selectedDate),
                  style: AppTextStyles.headingSmall,
                ),
                TextButton.icon(
                  onPressed: () {
                    final newDate = DateTime(
                      selectedDate.year,
                      selectedDate.month,
                      selectedDate.day + 1,
                    );
                    ref.read(selectedDateProvider.notifier).state = newDate;
                  },
                  icon: const Icon(Icons.chevron_right, size: 20),
                  label: Text('Next', style: AppTextStyles.bodyMedium),
                ),
              ],
            ),
          ),
          Expanded(
            child: tasksAsync.when(
              data: (tasks) {
                if (tasks.isEmpty) {
                  return EmptyState(
                    icon: Icons.check_circle_outline,
                    title: 'No tasks for today',
                    message: 'Tap the + button to add your first task',
                    buttonText: 'Add Task',
                    onButtonTap: () => _showTaskDialog(context, ref),
                  );
                }
                return ListView.builder(
                  padding: EdgeInsets.only(bottom: 80),
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return TaskCard(
                      task: task,
                      onToggle: () => _toggleTask(ref, task.id),
                      onEdit: () => _showTaskDialog(context, ref, task: task),
                      onDelete: () => _deleteTask(context, ref, task.id),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stack) => Center(
                child: Text('Error: $error', style: AppTextStyles.bodyMedium),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTaskDialog(context, ref),
        backgroundColor: AppColors.primary,
        icon: Icon(Icons.add, color: AppColors.inverseText),
        label: Text(
          'Add Task',
          style: AppTextStyles.buttonMedium.copyWith(color: AppColors.inverseText),
        ),
      ),
    );
  }

  void _showTaskDialog(BuildContext context, WidgetRef ref, {Task? task}) {
    showDialog(
      context: context,
      builder: (context) => TaskDialog(
        task: task,
        onSubmit: () async {
          await ref.refresh(tasksForDateProvider.future);
        },
      ),
    );
  }

  void _toggleTask(WidgetRef ref, String taskId) async {
    await ref.read(taskNotifierProvider.notifier).toggleTask(taskId);
    await ref.refresh(tasksForDateProvider.future);
  }

  void _deleteTask(BuildContext context, WidgetRef ref, String taskId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Task', style: AppTextStyles.headingSmall),
        content: Text('Are you sure you want to delete this task?', style: AppTextStyles.bodyMedium),
        actions: [
          AppButton(
            text: 'Cancel',
            type: AppButtonType.text,
            onPressed: () => Navigator.pop(context),
          ),
          AppButton(
            text: 'Delete',
            onPressed: () async {
              await ref.read(taskNotifierProvider.notifier).deleteTask(taskId);
              await ref.refresh(tasksForDateProvider.future);
              if (context.mounted) Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    final today = DateTime.now();
    final tomorrow = DateTime(today.year, today.month, today.day + 1);
    final yesterday = DateTime(today.year, today.month, today.day - 1);
    final dateOnly = DateTime(date.year, date.month, date.day);

    if (dateOnly == today) return 'Today';
    if (dateOnly == tomorrow) return 'Tomorrow';
    if (dateOnly == yesterday) return 'Yesterday';

    return '${months[date.month - 1]} ${date.day}';
  }
}

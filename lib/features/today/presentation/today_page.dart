import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'widgets/today_header.dart';
import 'widgets/progress_card.dart';
import 'widgets/quick_actions.dart';
import 'widgets/placeholder_section.dart';
import '../../planner/presentation/providers/task_providers.dart';
import '../../medication/presentation/providers/medication_providers.dart';

class TodayPage extends ConsumerWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksForDateProvider);
    final medicationsAsync = ref.watch(todaysMedicationsProvider);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 16),
          children: [
            const TodayHeader(),
            tasksAsync.when(
              data: (tasks) {
                final completed = tasks.where((t) => t.isCompleted).length;
                return ProgressCard(
                  totalTasks: tasks.length,
                  completedTasks: completed,
                );
              },
              loading: () => const ProgressCard(totalTasks: 0, completedTasks: 0),
              error: (_, __) => const ProgressCard(totalTasks: 0, completedTasks: 0),
            ),
            const QuickActions(),
            tasksAsync.when(
              data: (tasks) {
                final todayTasks = tasks.where((t) => !t.isCompleted).toList();
                if (todayTasks.isEmpty) {
                  return PlaceholderSection(
                    title: "Today's Tasks",
                    message: 'No tasks for today',
                    icon: Icons.check_circle_outline,
                  );
                }
                return PlaceholderSection(
                  title: "Today's Tasks",
                  message: '${todayTasks.length} task(s) pending',
                  icon: Icons.check_circle_outline,
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
            medicationsAsync.when(
              data: (medications) {
                if (medications.isEmpty) {
                  return PlaceholderSection(
                    title: "Today's Medications",
                    message: 'No medications scheduled',
                    icon: Icons.medication_outlined,
                  );
                }
                return PlaceholderSection(
                  title: "Today's Medications",
                  message: '${medications.length} medication(s) pending',
                  icon: Icons.medication_outlined,
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (_, __) => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

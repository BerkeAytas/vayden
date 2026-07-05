import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../styles/app_colors.dart';
import '../../../../styles/app_spacing.dart';
import '../../../../styles/app_text_styles.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/empty_state.dart';
import '../domain/entities/medication.dart';
import './providers/medication_providers.dart';
import './widgets/medication_card.dart';
import './widgets/medication_dialog.dart';

class MedicationPage extends ConsumerWidget {
  const MedicationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final medicationsAsync = ref.watch(todaysMedicationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Medications',
          style: AppTextStyles.headingMedium,
        ),
      ),
      body: medicationsAsync.when(
        data: (medications) {
          if (medications.isEmpty) {
            return EmptyState(
              icon: Icons.medication_outlined,
              title: 'No medications scheduled',
              message: 'Tap the + button to add your first medication',
              buttonText: 'Add Medication',
              onButtonTap: () => _showMedicationDialog(context, ref),
            );
          }
          return ListView.builder(
            padding: EdgeInsets.only(bottom: 80),
            itemCount: medications.length,
            itemBuilder: (context, index) {
              final medication = medications[index];
              return MedicationCard(
                medication: medication,
                onToggleTaken: () => _toggleTaken(ref, medication.id),
                onEdit: () => _showMedicationDialog(context, ref, medication: medication),
                onDelete: () => _deleteMedication(context, ref, medication.id),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(
          child: Text('Error: $error', style: AppTextStyles.bodyMedium),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showMedicationDialog(context, ref),
        backgroundColor: AppColors.primary,
        icon: Icon(Icons.add, color: AppColors.inverseText),
        label: Text(
          'Add Medication',
          style: AppTextStyles.buttonMedium.copyWith(color: AppColors.inverseText),
        ),
      ),
    );
  }

  void _showMedicationDialog(BuildContext context, WidgetRef ref, {Medication? medication}) {
    showDialog(
      context: context,
      builder: (context) => MedicationDialog(
        medication: medication,
        onSubmit: () {
          ref.invalidate(todaysMedicationsProvider);
        },
      ),
    );
  }

  void _toggleTaken(WidgetRef ref, String medicationId) async {
    await ref.read(medicationNotifierProvider.notifier).markAsTaken(medicationId);
    ref.invalidate(todaysMedicationsProvider);
  }

  void _deleteMedication(BuildContext context, WidgetRef ref, String medicationId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Medication', style: AppTextStyles.headingSmall),
        content: Text('Are you sure you want to delete this medication?', style: AppTextStyles.bodyMedium),
        actions: [
          AppButton(
            text: 'Cancel',
            type: AppButtonType.text,
            onPressed: () => Navigator.pop(context),
          ),
          AppButton(
            text: 'Delete',
            onPressed: () async {
              await ref.read(medicationNotifierProvider.notifier).deleteMedication(medicationId);
              ref.invalidate(todaysMedicationsProvider);
            },
          ),
        ],
      ),
    );
  }
}

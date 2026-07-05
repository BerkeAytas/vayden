import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/medication.dart';
import '../providers/medication_providers.dart';
import '../../../../styles/app_colors.dart';
import '../../../../styles/app_spacing.dart';
import '../../../../styles/app_text_styles.dart';
import '../../../../widgets/app_button.dart';
import '../../../../widgets/primary_text_field.dart';

class MedicationDialog extends ConsumerStatefulWidget {
  final Medication? medication;
  final VoidCallback? onSubmit;

  const MedicationDialog({
    super.key,
    this.medication,
    this.onSubmit,
  });

  @override
  ConsumerState<MedicationDialog> createState() => _MedicationDialogState();
}

class _MedicationDialogState extends ConsumerState<MedicationDialog> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _dosageController;
  late TimeOfDay _selectedTime;
  late bool _repeatDaily;

  bool get _isEditMode => widget.medication != null;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.medication?.name ?? '');
    _dosageController = TextEditingController(text: widget.medication?.dosage ?? '');
    _repeatDaily = widget.medication?.repeatDaily ?? true;

    if (widget.medication?.time != null) {
      final parts = widget.medication!.time.split(':');
      _selectedTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
    } else {
      _selectedTime = TimeOfDay.now();
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _dosageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        _isEditMode ? 'Edit Medication' : 'Add Medication',
        style: AppTextStyles.headingSmall,
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PrimaryTextField(
              label: 'Medication Name',
              hintText: 'e.g. Vitamin D, Omega 3',
              isRequired: true,
              controller: _nameController,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter a medication name';
                }
                return null;
              },
            ),
            const SizedBox(height: AppSpacing.md),
            PrimaryTextField(
              label: 'Dosage',
              hintText: 'e.g. 1000 IU, 500mg',
              controller: _dosageController,
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Time: ${_selectedTime.format(context)}',
                    style: AppTextStyles.bodyMedium,
                  ),
                ),
                TextButton.icon(
                  onPressed: _selectTime,
                  icon: const Icon(Icons.access_time_outlined, size: 20),
                  label: Text(
                    'Change',
                    style: AppTextStyles.buttonMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Text('Repeat Daily', style: AppTextStyles.bodyMedium),
                const Spacer(),
                Switch(
                  value: _repeatDaily,
                  onChanged: (value) {
                    setState(() {
                      _repeatDaily = value;
                    });
                  },
                  activeColor: AppColors.primary,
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
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _submit() async {
    if (_formKey.currentState!.validate()) {
      final medication = Medication(
        id: widget.medication?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        name: _nameController.text,
        dosage: _dosageController.text.isEmpty ? null : _dosageController.text,
        time: '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
        isTakenToday: widget.medication?.isTakenToday ?? false,
        repeatDaily: _repeatDaily,
        createdAt: widget.medication?.createdAt ?? DateTime.now(),
      );

      if (_isEditMode) {
        await ref.read(medicationNotifierProvider.notifier).updateMedication(medication);
      } else {
        await ref.read(medicationNotifierProvider.notifier).addMedication(medication);
      }

      widget.onSubmit?.call();
      if (mounted) Navigator.pop(context);
    }
  }
}

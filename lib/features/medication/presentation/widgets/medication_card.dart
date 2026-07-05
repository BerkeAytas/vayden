import 'package:flutter/material.dart';
import '../../../../styles/app_colors.dart';
import '../../../../styles/app_spacing.dart';
import '../../../../styles/app_text_styles.dart';
import '../../../../widgets/app_card.dart';
import '../../domain/entities/medication.dart';

class MedicationCard extends StatelessWidget {
  final Medication medication;
  final VoidCallback onToggleTaken;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const MedicationCard({
    super.key,
    required this.medication,
    required this.onToggleTaken,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xl, vertical: AppSpacing.sm),
      padding: AppSpacing.cardPadding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Checkbox(
            isChecked: medication.isTakenToday,
            onToggle: onToggleTaken,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  medication.name,
                  style: AppTextStyles.bodyLarge.copyWith(
                    decoration: medication.isTakenToday ? TextDecoration.lineThrough : null,
                    color: medication.isTakenToday ? AppColors.tertiaryText : AppColors.primaryText,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (medication.dosage != null && medication.dosage!.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    medication.dosage!,
                    style: AppTextStyles.bodyMedium.copyWith(
                      decoration: medication.isTakenToday ? TextDecoration.lineThrough : null,
                      color: medication.isTakenToday ? AppColors.tertiaryText : AppColors.secondaryText,
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.xs),
                Row(
                  children: [
                    Icon(Icons.access_time_outlined, size: 14, color: AppColors.tertiaryText),
                    const SizedBox(width: AppSpacing.xs),
                    Text(
                      medication.time,
                      style: AppTextStyles.caption,
                    ),
                    if (medication.repeatDaily) ...[
                      const SizedBox(width: AppSpacing.sm),
                      Icon(Icons.repeat_outlined, size: 14, color: AppColors.tertiaryText),
                    ],
                  ],
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert_outlined, color: AppColors.tertiaryText, size: 20),
            onSelected: (value) {
              if (value == 'edit') {
                onEdit();
              } else if (value == 'delete') {
                onDelete();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(Icons.edit_outlined, size: 18, color: AppColors.primaryText),
                    const SizedBox(width: AppSpacing.sm),
                    Text('Edit', style: AppTextStyles.bodyMedium),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, size: 18, color: AppColors.error),
                    const SizedBox(width: AppSpacing.sm),
                    Text('Delete', style: AppTextStyles.bodyMedium.copyWith(color: AppColors.error)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Checkbox extends StatelessWidget {
  final bool isChecked;
  final VoidCallback onToggle;

  const _Checkbox({
    required this.isChecked,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: isChecked ? AppColors.success : AppColors.divider,
            width: 2,
          ),
          color: isChecked ? AppColors.success : AppColors.surface,
        ),
        child: isChecked ? const Icon(Icons.check, size: 18, color: AppColors.inverseText) : null,
      ),
    );
  }
}

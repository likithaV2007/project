import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../models/child.dart';

class ChildStatusCard extends StatelessWidget {
  final Child child;
  final VoidCallback onTap;

  const ChildStatusCard({super.key, required this.child, required this.onTap});

  Color _getStatusColor() {
    switch (child.status) {
      case 'in_transit': return AppColors.statusInTransit;
      case 'arrived': return AppColors.statusArrived;
      case 'picked': return AppColors.statusActive;
      default: return AppColors.statusNotPicked;
    }
  }

  String _getStatusText() {
    switch (child.status) {
      case 'in_transit': return 'In Transit';
      case 'arrived': return 'Arrived';
      case 'picked': return 'Picked Up';
      default: return 'Not Picked';
    }
  }

  IconData _getStatusIcon() {
    switch (child.status) {
      case 'in_transit': return Icons.directions_bus;
      case 'arrived': return Icons.check_circle;
      case 'picked': return Icons.check_circle;
      default: return Icons.schedule;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: AppColors.primary.withOpacity(0.1),
                child: Text(child.name[0], style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(child.name, style: AppTextStyles.h3),
                    const SizedBox(height: 4),
                    Text('Grade ${child.grade} • ${child.school}', style: AppTextStyles.bodySmall),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: _getStatusColor().withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(_getStatusIcon(), size: 16, color: _getStatusColor()),
                          const SizedBox(width: 6),
                          Text(_getStatusText(), style: TextStyle(color: _getStatusColor(), fontWeight: FontWeight.w600, fontSize: 12)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: AppColors.textHint),
            ],
          ),
        ),
      ),
    );
  }
}

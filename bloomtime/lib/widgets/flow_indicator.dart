import 'package:flutter/material.dart';
import '../models/period_entry.dart';
import '../theme/app_theme.dart';

class FlowIndicator extends StatelessWidget {
  final FlowLevel flow;
  final double size;

  const FlowIndicator({
    super.key,
    required this.flow,
    this.size = 12,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _getFlowColor(),
      ),
    );
  }

  Color _getFlowColor() {
    switch (flow) {
      case FlowLevel.none:
        return Colors.grey.shade300;
      case FlowLevel.light:
        return AppTheme.lightFlow;
      case FlowLevel.medium:
        return AppTheme.mediumFlow;
      case FlowLevel.heavy:
        return AppTheme.heavyFlow;
    }
  }
}
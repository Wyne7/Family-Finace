import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../formatters.dart';

class AmountBadge extends StatelessWidget {
  const AmountBadge({
    super.key,
    required this.label,
    required this.amount,
    required this.isIncome,
  });

  final String label;
  final double amount;
  final bool isIncome;

  @override
  Widget build(BuildContext context) {
    final color = isIncome ? AppTheme.incomeGreen : AppTheme.expenseRed;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Text(
            formatMoney(amount),
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

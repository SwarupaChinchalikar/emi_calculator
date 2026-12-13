import 'package:emi_calculator/models/emi_result.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ResultCard extends StatelessWidget {
  const ResultCard({super.key, required this.result, required this.format});

  final EmiResult result;
  final NumberFormat format;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text('Monthly EMI', style: theme.textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              format.format(result.monthlyEmi),
              style: theme.textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const Divider(height: 32),
            _row('Total interest', format.format(result.totalInterest), theme),
            const SizedBox(height: 8),
            _row('Total payment', format.format(result.totalPayment), theme),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: theme.textTheme.bodyLarge),
        Text(value, style: theme.textTheme.titleMedium),
      ],
    );
  }
}
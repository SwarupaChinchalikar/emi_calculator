import 'dart:math';

import 'package:emi_calculator/models/emi_result.dart';

/// Calculates EMI using the reducing-balance method with monthly compounding.
///
/// EMI = P * r * (1 + r)^n / ((1 + r)^n - 1)
///   P = principal, r = monthly rate, n = tenure in months
EmiResult calculateEmi({
  required double principal,
  required double annualRatePercent,
  required int tenureMonths,
}) {
  if (principal <= 0 || tenureMonths <= 0 || annualRatePercent < 0) {
    throw ArgumentError('Principal and tenure must be positive; rate cannot be negative.');
  }

  final monthlyRate = annualRatePercent / 12 / 100;

  // With 0% interest the formula divides by zero, so split the principal evenly.
  final emi = monthlyRate == 0
      ? principal / tenureMonths
      : principal *
          monthlyRate *
          pow(1 + monthlyRate, tenureMonths) /
          (pow(1 + monthlyRate, tenureMonths) - 1);

  final totalPayment = emi * tenureMonths;

  return EmiResult(
    monthlyEmi: emi,
    totalPayment: totalPayment,
    totalInterest: totalPayment - principal,
  );
}
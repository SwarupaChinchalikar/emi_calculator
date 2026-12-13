import 'package:emi_calculator/utils/emi_calculator.dart';
import 'package:emi_calculator/utils/validators.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('calculateEmi', () {
    test('standard loan: ₹10,00,000 at 10% for 5 years', () {
      final result = calculateEmi(
        principal: 1000000,
        annualRatePercent: 10,
        tenureMonths: 60,
      );
      expect(result.monthlyEmi, closeTo(21247.04, 0.01));
      expect(result.totalInterest, closeTo(274822.4, 1));
    });

    test('zero interest splits principal evenly', () {
      final result = calculateEmi(
        principal: 120000,
        annualRatePercent: 0,
        tenureMonths: 12,
      );
      expect(result.monthlyEmi, 10000);
      expect(result.totalInterest, 0);
    });

    test('1-month tenure: principal plus one month of interest', () {
      final result = calculateEmi(
        principal: 100000,
        annualRatePercent: 12,
        tenureMonths: 1,
      );
      // Monthly rate = 12 / 12 / 100 = 1%, so EMI = 100000 * 1.01 = 101000
      expect(result.monthlyEmi, closeTo(101000, 0.01));
      expect(result.totalInterest, closeTo(1000, 0.01));
    });

    test('throws on invalid input', () {
      expect(
        () => calculateEmi(principal: 0, annualRatePercent: 10, tenureMonths: 12),
        throwsArgumentError,
      );
    });
  });

  group('validators', () {
    test('amount', () {
      expect(validateAmount(''), isNotNull);
      expect(validateAmount('-5'), isNotNull);
      expect(validateAmount('abc'), isNotNull);
      expect(validateAmount('5000000000'), isNotNull);
      expect(validateAmount('500000'), isNull);
    });

    test('rate', () {
      expect(validateRate(''), isNotNull);
      expect(validateRate('41'), isNotNull);
      expect(validateRate('0'), isNull);
      expect(validateRate('8.5'), isNull);
    });

    test('tenure respects the unit', () {
      expect(validateTenure('31', inYears: true), isNotNull);
      expect(validateTenure('31', inYears: false), isNull);
      expect(validateTenure('0', inYears: true), isNotNull);
      expect(validateTenure('361', inYears: false), isNotNull);
    });
  });
}
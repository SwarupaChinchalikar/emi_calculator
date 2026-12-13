const double maxLoanAmount = 1000000000; // ₹100 crore
const double maxInterestRate = 40; // % per year
const int maxTenureYears = 30;
const int maxTenureMonths = maxTenureYears * 12;

String? validateAmount(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Please enter the loan amount';

  final amount = double.tryParse(text);
  if (amount == null) return 'Enter a valid number';
  if (amount <= 0) return 'Amount must be greater than 0';
  if (amount > maxLoanAmount) return 'Amount cannot exceed ₹100 crore';
  return null;
}

String? validateRate(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Please enter the interest rate';

  final rate = double.tryParse(text);
  if (rate == null) return 'Enter a valid number';
  if (rate < 0) return 'Rate cannot be negative';
  if (rate > maxInterestRate) return 'Rate cannot exceed $maxInterestRate%';
  return null;
}

String? validateTenure(String? value, {required bool inYears}) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Please enter the tenure';

  final tenure = int.tryParse(text);
  if (tenure == null) return 'Enter a whole number';
  if (tenure <= 0) return 'Tenure must be at least 1';

  final max = inYears ? maxTenureYears : maxTenureMonths;
  if (tenure > max) {
    return 'Tenure cannot exceed $max ${inYears ? 'years' : 'months'}';
  }
  return null;
}
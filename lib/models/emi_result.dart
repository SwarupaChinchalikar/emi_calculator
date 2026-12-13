/// Result of an EMI calculation. All amounts are in rupees.
class EmiResult {
  const EmiResult({
    required this.monthlyEmi,
    required this.totalPayment,
    required this.totalInterest,
  });

  final double monthlyEmi;
  final double totalPayment;
  final double totalInterest;
}
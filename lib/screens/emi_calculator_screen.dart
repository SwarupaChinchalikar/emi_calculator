import 'package:emi_calculator/models/emi_result.dart';
import 'package:emi_calculator/models/enum.dart';
import 'package:emi_calculator/utils/emi_calculator.dart';
import 'package:emi_calculator/utils/validators.dart';
import 'package:emi_calculator/widgets/number_input_field.dart';
import 'package:emi_calculator/widgets/result_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class EmiCalculatorScreen extends StatefulWidget {
  const EmiCalculatorScreen({super.key});

  @override
  State<EmiCalculatorScreen> createState() => _EmiCalculatorScreenState();
}

class _EmiCalculatorScreenState extends State<EmiCalculatorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _rateController = TextEditingController();
  final _tenureController = TextEditingController();

  TenureUnit _tenureUnit = TenureUnit.years;
  EmiResult? _result;

  static final _currency = NumberFormat.currency(
    locale: 'en_IN',
    symbol: '₹',
    decimalDigits: 0,
  );

  @override
  void dispose() {
    _amountController.dispose();
    _rateController.dispose();
    _tenureController.dispose();
    super.dispose();
  }

  bool get _inYears => _tenureUnit == TenureUnit.years;

  void _calculate() {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      setState(() => _result = null);
      return;
    }

    final tenure = int.parse(_tenureController.text.trim());

    setState(() {
      _result = calculateEmi(
        principal: double.parse(_amountController.text.trim()),
        annualRatePercent: double.parse(_rateController.text.trim()),
        tenureMonths: _inYears ? tenure * 12 : tenure,
      );
    });
  }

  void _reset() {
    _formKey.currentState!.reset();
    _amountController.clear();
    _rateController.clear();
    _tenureController.clear();
    setState(() {
      _tenureUnit = TenureUnit.years;
      _result = null;
    });
  }

  /// Hides a stale result as soon as the user edits any input.
  void _clearResult([String? _]) {
    if (_result != null) setState(() => _result = null);
  }

  void _onUnitChanged(Set<TenureUnit> selection) {
    setState(() {
      _tenureUnit = selection.first;
      _result = null;
    });
    // Re-check the tenure against the new limit if something is already typed.
    if (_tenureController.text.isNotEmpty) {
      _formKey.currentState!.validate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Loan EMI Calculator')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    NumberInputField(
                      controller: _amountController,
                      label: 'Loan amount (₹)',
                      prefixText: '₹ ',
                      validator: validateAmount,
                      onChanged: _clearResult,
                    ),
                    const SizedBox(height: 16),
                    NumberInputField(
                      controller: _rateController,
                      label: 'Yearly interest rate (%)',
                      suffixText: '%',
                      validator: validateRate,
                      onChanged: _clearResult,
                    ),
                    const SizedBox(height: 16),
                    NumberInputField(
                      controller: _tenureController,
                      label: 'Loan tenure (${_inYears ? 'years' : 'months'})',
                      allowDecimal: false,
                      validator: (value) => validateTenure(value, inYears: _inYears),
                      onChanged: _clearResult,
                    ),
                    const SizedBox(height: 12),
                    _buildUnitToggle(),
                    const SizedBox(height: 24),
                    _buildButtons(),
                    const SizedBox(height: 24),
                    if (_result != null) ResultCard(result: _result!, format: _currency),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUnitToggle() {
    return SegmentedButton<TenureUnit>(
      segments: const [
        ButtonSegment(value: TenureUnit.years, label: Text('Years')),
        ButtonSegment(value: TenureUnit.months, label: Text('Months')),
      ],
      selected: {_tenureUnit},
      onSelectionChanged: _onUnitChanged,
    );
  }

  Widget _buildButtons() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: FilledButton(
            onPressed: _calculate,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: const Text('Calculate EMI'),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: OutlinedButton(
            onPressed: _reset,
            style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
            child: const Text('Reset'),
          ),
        ),
      ],
    );
  }
}
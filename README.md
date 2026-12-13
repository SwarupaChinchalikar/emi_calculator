# Loan EMI Calculator

A small Flutter app that calculates the monthly EMI, total interest and total
payment for a loan. Built mobile-first and all calculations run on the device, so no network is needed after the app loads.

**Live demo:** <https://swarupachinchalikar.github.io/emi_calculator/>

![EMI Calculator screenshot](assets/screenshots/app.png)

## Features
- Inputs: loan amount, yearly interest rate, tenure (years or months)
- Inline validation with plain-language error messages
- Results: monthly EMI, total interest, total payment
- Stale results are hidden as soon as an input changes

## Formula
EMI = P × r × (1 + r)^n / ((1 + r)^n − 1)

- P = loan amount, r = annual rate / 12 / 100, n = tenure in months
- If the rate is 0, EMI = P / n

Assumptions: reducing-balance method, monthly compounding, fixed rate.

## Validation rules
| Field | Rule |
|-------|------|
| Amount | Required, > 0, max ₹100 crore |
| Interest rate | Required, 0 to 40% |
| Tenure | Required, whole number, 1 to 30 years (360 months) |

## Project structure
- `lib/main.dart` – app entry point
- `lib/screens/emi_calculator_screen.dart` – main screen (form state and layout)
- `lib/widgets/` – reusable UI pieces (`result_card.dart`, `number_input_field.dart`)
- `lib/models/` – data types (`emi_result.dart`, tenure unit enum)
- `lib/utils/emi_calculator.dart` – EMI calculation logic (no UI)
- `lib/utils/validators.dart` – input validation
- `test/emi_test.dart` – unit tests for the calculation and validators

## Run locally
```bash
flutter pub get
flutter run -d chrome
flutter test
```

## Why Flutter?
As this is a mobile developer role, I chose Flutter, the framework I'm most comfortable with. I'd be glad to share a React version if you'd prefer.
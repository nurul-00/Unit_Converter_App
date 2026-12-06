# Unit Converter App — Flutter

<p align="center"><strong>A Flutter assignment project using Provider for application state management.</strong></p>

## Table of Contents
- [Overview](#overview)
- [Technology Stack](#technology-stack)
- [Project Structure](#project-structure)
- [Requirements](#requirements)
- [Getting Started](#getting-started)
- [Run the App](#run-the-app)
- [Conversion Logic and Validation](#conversion-logic-and-validation)
- [Quality Checks](#quality-checks)
- [Current Scope](#current-scope)
- [Potential Improvements](#potential-improvements)
- [License](#license)

## Overview
**Unit Converter App** is a Flutter learning project configured with Provider for state management. It provides a foundation for building a user interface that accepts a value, selects units, and presents a converted result.

The exact conversion categories and formulas must be checked in the current implementation. This README does not assume that every common measurement category is supported.

## Technology Stack
- Flutter
- Dart
- Provider
- Material UI

## Project Structure
```text
Unit_Converter_App/
├── lib/
│   └── main.dart       # Current application entry point
├── pubspec.yaml        # Package and dependency configuration
└── README.md
```

The current application entry point is concentrated in `lib/main.dart`. As more conversion categories are added, separating conversion logic from UI will improve maintainability.

## Requirements
- Flutter SDK compatible with the project's SDK constraints.
- Dart SDK bundled with Flutter.
- Android Studio or VS Code with Flutter and Dart extensions.
- Android emulator or supported device.

Verify the environment:
```bash
flutter doctor
```

## Getting Started
Clone the repository:
```bash
git clone https://github.com/nurul-00/Unit_Converter_App.git
cd Unit_Converter_App
```

Install dependencies:
```bash
flutter pub get
```

## Run the App
```bash
flutter run
```

List available targets:
```bash
flutter devices
```

## Conversion Logic and Validation
When reviewing or extending the app, identify:
1. Which conversion categories are available.
2. Which source and destination units can be selected.
3. How conversion factors or formulas are represented.
4. How decimal precision and rounding are handled.
5. How empty, invalid, zero, and negative values are treated.

Test conversion formulas against known reference values. Be careful with temperature conversions and other categories that require an offset rather than a simple multiplication factor.

## Quality Checks
```bash
flutter analyze
flutter test
```

## Current Scope
The repository declares Provider and a Flutter app entry point. Confirm the exact supported units, formulas, history behavior, and validation rules from the source before documenting them as implemented.

## Potential Improvements
- Move conversion formulas into a dedicated service or utility.
- Add unit tests for each supported conversion.
- Add input validation and clear error messages.
- Add category and unit search if the list grows.
- Add copy-result functionality.
- Improve accessibility and responsive layout.
- Add screenshots of the current application.
- Configure CI for formatting, analysis, and tests.

## License
No explicit open-source license is currently specified. Unless a license is added, the source remains subject to the repository owner's rights. Contact the owner before reuse or redistribution.

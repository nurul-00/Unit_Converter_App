import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ConverterProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: UnitConverterApp(),
      ),
    ),
  );
}

// --- 1. STATE MANAGEMENT (Provider) ---
class ConverterProvider extends ChangeNotifier {
  String _selectedCategory = 'Length';
  double _inputValue = 0;
  String _fromUnit = 'Meter';
  String _toUnit = 'Kilometer';
  double _result = 0;

  // Getters
  String get selectedCategory => _selectedCategory;
  String get fromUnit => _fromUnit;
  String get toUnit => _toUnit;
  double get result => _result;

  void setCategory(String category) {
    _selectedCategory = category;
    // Set default units for each category
    if (category == 'Length') {
      _fromUnit = 'Meter';
      _toUnit = 'Kilometer';
    } else if (category == 'Weight') {
      _fromUnit = 'Gram';
      _toUnit = 'Kilogram';
    } else {
      _fromUnit = 'Celsius';
      _toUnit = 'Fahrenheit';
    }
    calculate();
  }

  void updateValue(String val) {
    _inputValue = double.tryParse(val) ?? 0;
    calculate();
  }

  void updateUnits({String? from, String? to}) {
    if (from != null) _fromUnit = from;
    if (to != null) _toUnit = to;
    calculate();
  }

  void swapUnits() {
    String temp = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = temp;
    calculate();
  }

  void calculate() {
    _result = _convertLogic(_inputValue, _selectedCategory, _fromUnit, _toUnit);
    notifyListeners();
  }

  // --- 2. CONVERSION LOGIC ---
  double _convertLogic(double value, String cat, String from, String to) {
    if (from == to) return value;

    if (cat == 'Length') {
      Map<String, double> toMeter = {'Meter': 1.0, 'Kilometer': 1000.0, 'Mile': 1609.34};
      double meters = value * toMeter[from]!;
      return meters / toMeter[to]!;
    }

    if (cat == 'Weight') {
      Map<String, double> toGram = {'Gram': 1.0, 'Kilogram': 1000.0, 'Pound': 453.592};
      double grams = value * toGram[from]!;
      return grams / toGram[to]!;
    }

    if (cat == 'Temp') {
      if (from == 'Celsius' && to == 'Fahrenheit') return (value * 9 / 5) + 32;
      if (from == 'Fahrenheit' && to == 'Celsius') return (value - 32) * 5 / 9;
    }
    return value;
  }
}

// --- 3. UI LAYER ---
class UnitConverterApp extends StatelessWidget {
  const UnitConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Unit Converter", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        elevation: 0,
      ),
      body: Consumer<ConverterProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                // Category Tabs
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: ['Length', 'Weight', 'Temp'].map((cat) {
                      bool isSelected = provider.selectedCategory == cat;
                      return Expanded(
                        child: GestureDetector(
                          onTap: () => provider.setCategory(cat),
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.blueAccent : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              cat,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.black54,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 30),

                // Input Field
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Enter Value", style: TextStyle(color: Colors.grey)),
                    const SizedBox(height: 8),
                    TextField(
                      keyboardType: TextInputType.number,
                      onChanged: (val) => provider.updateValue(val),
                      decoration: InputDecoration(
                        hintText: "25",
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // From Unit Dropdown
                _buildDropdownLabel("From"),
                _buildDropdown(
                  value: provider.fromUnit,
                  onChanged: (val) => provider.updateUnits(from: val),
                  items: _getUnitList(provider.selectedCategory),
                ),

                // Swap Button
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: IconButton(
                    onPressed: () => provider.swapUnits(),
                    icon: const Icon(Icons.swap_vertical_circle, size: 50, color: Colors.blueAccent),
                  ),
                ),

                // To Unit Dropdown
                _buildDropdownLabel("To"),
                _buildDropdown(
                  value: provider.toUnit,
                  onChanged: (val) => provider.updateUnits(to: val),
                  items: _getUnitList(provider.selectedCategory),
                ),

                const SizedBox(height: 30),

                // Real-time Result Box
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.blueAccent.withOpacity(0.2)),
                  ),
                  child: Column(
                    children: [
                      const Text("Result:", style: TextStyle(color: Colors.grey)),
                      const SizedBox(height: 10),
                      Text(
                        "${provider.result.toStringAsFixed(3)} ${provider.toUnit}",
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // UI Helpers
  Widget _buildDropdownLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Align(alignment: Alignment.centerLeft, child: Text(label, style: const TextStyle(color: Colors.grey))),
  );

  Widget _buildDropdown({required String value, required Function(String?) onChanged, required List<String> items}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          onChanged: onChanged,
          items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
        ),
      ),
    );
  }

  List<String> _getUnitList(String category) {
    if (category == 'Length') return ['Meter', 'Kilometer', 'Mile'];
    if (category == 'Weight') return ['Gram', 'Kilogram', 'Pound'];
    return ['Celsius', 'Fahrenheit'];
  }
}
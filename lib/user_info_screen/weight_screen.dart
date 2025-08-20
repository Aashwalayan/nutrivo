import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'male_body_fat_screen.dart';
import 'female_body_fat_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WeightScreen extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double height;

  const WeightScreen({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.height,
  });

  @override
  State<WeightScreen> createState() => _WeightScreenState();
}

class _WeightScreenState extends State<WeightScreen> {
  bool isMetric = true;
  int kg = 60;
  int grams = 0;
  int pounds = 132;
  int ounces = 0;

  void _goToNextScreen() async {
  double weight = isMetric ? kg + (grams / 1000) : pounds + (ounces / 16);

  // Save weight to SharedPreferences
  final prefs = await SharedPreferences.getInstance();
  await prefs.setDouble('weight', weight);

  if (widget.gender.toLowerCase() == 'male') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => MaleBodyFatScreen(
          name: widget.name,
          gender: widget.gender,
          age: widget.age,
          height: widget.height,
          weight: weight,
        ),
      ),
    );
  } else {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FemaleBodyFatScreen(
          name: widget.name,
          gender: widget.gender,
          age: widget.age,
          height: widget.height,
          weight: weight,
        ),
      ),
    );
  }
}


  Widget _buildMetricSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _picker(kg, 20, 200, 'kg', (val) => setState(() => kg = val)),
        _picker(grams, 0, 950, 'g', (val) => setState(() => grams = val), step: 50),
      ],
    );
  }

  Widget _buildImperialSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _picker(pounds, 50, 400, 'lbs', (val) => setState(() => pounds = val)),
        _picker(ounces, 0, 15, 'oz', (val) => setState(() => ounces = val)),
      ],
    );
  }

  Widget _picker(int value, int min, int max, String label, Function(int) onChanged, {int step = 1}) {
    final itemCount = ((max - min) ~/ step) + 1;
    return Column(
      children: [
        SizedBox(
          height: 150,
          width: 100,
          child: CupertinoPicker(
            itemExtent: 32,
            scrollController: FixedExtentScrollController(initialItem: (value - min) ~/ step),
            onSelectedItemChanged: (index) => onChanged(min + (index * step)),
            children: List.generate(
              itemCount,
              (index) => Center(
                child: Text(
                  '${min + (index * step)} $label',
                  style: const TextStyle(
                    color: Colors.black87, // Changed from white to match theme
                    fontSize: 18,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF8F0), Color(0xFFFFECD9)], // Theme matches previous screens
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),
            const Text(
              "What's your weight?",
              style: TextStyle(fontSize: 32, color: Colors.black87, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "This helps us personalize your plan",
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            const SizedBox(height: 60),
            Center(child: isMetric ? _buildMetricSelector() : _buildImperialSelector()),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => setState(() => isMetric = !isMetric),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Text(
                      isMetric ? "Switch to Imperial" : "Switch to Metric",
                      style: const TextStyle(
                        color: Colors.black87,
                        fontSize: 14,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: _goToNextScreen,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF9F1C),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text("Next"),
                ),
              ],
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'weight_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HeightScreen extends StatefulWidget {
  final String name;
  final String gender;
  final int age;

  const HeightScreen({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
  });

  @override
  State<HeightScreen> createState() => _HeightScreenState();
}

class _HeightScreenState extends State<HeightScreen> {
  bool isMetric = true;
  int cm = 170;
  int feet = 5;
  int inches = 7;

 void _goToNextScreen() async {
  final heightInCm = isMetric ? cm : ((feet * 30.48) + (inches * 2.54)).round();

  final prefs = await SharedPreferences.getInstance();
  await prefs.setDouble('height', heightInCm.toDouble());

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => WeightScreen(
        name: widget.name,
        gender: widget.gender,
        age: widget.age,
        height: heightInCm.toDouble(),
      ),
    ),
  );
}


  Widget _buildMetricSelector() {
    return _picker(cm, 100, 250, 'cm', (val) => setState(() => cm = val));
  }

  Widget _buildImperialSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _picker(feet, 3, 8, 'ft', (val) => setState(() => feet = val)),
        _picker(inches, 0, 11, 'in', (val) => setState(() => inches = val)),
      ],
    );
  }

  Widget _picker(int value, int min, int max, String label, Function(int) onChanged) {
    return Column(
      children: [
        SizedBox(
          height: 150,
          width: 100,
          child: CupertinoPicker(
            itemExtent: 32,
            scrollController: FixedExtentScrollController(initialItem: value - min),
            onSelectedItemChanged: (index) => onChanged(min + index),
            children: List.generate(
              max - min + 1,
              (index) => Center(
                child: Text(
                  '${min + index} $label',
                  style: const TextStyle(
                    color: Colors.black87,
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
            colors: [Color(0xFFFFF8F0), Color(0xFFFFECD9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 100),
            const Text(
              "What's your height?",
              style: TextStyle(
                fontSize: 32,
                color: Colors.black87,
                fontWeight: FontWeight.bold,
              ),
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
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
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

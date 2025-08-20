import 'package:flutter/material.dart';
import 'package:nutrivo/user_info_screen/height_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AgeScreen extends StatefulWidget {
  final String name;
  final String gender;

  const AgeScreen({super.key, required this.name, required this.gender});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  int selectedAge = 18;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFFFF8F0), Color(0xFFFFECD9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Text(
                "Hi ${widget.name}, your age?",
                style: const TextStyle(
                  fontSize: 30,
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                "Please select your age",
                style: TextStyle(color: Colors.black87),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    ListWheelScrollView.useDelegate(
                      itemExtent: 60,
                      diameterRatio: 1.5,
                      physics: const FixedExtentScrollPhysics(),
                      perspective: 0.003,
                      onSelectedItemChanged: (index) {
                        setState(() {
                          selectedAge = index + 10;
                        });
                      },
                      childDelegate: ListWheelChildBuilderDelegate(
                        childCount: 91,
                        builder: (context, index) {
                          int age = index + 10;
                          bool isSelected = selectedAge == age;
                          return Center(
                            child: Text(
                              "$age",
                              style: TextStyle(
                                fontSize: isSelected ? 36 : 22,
                                color: isSelected ? Colors.black : Colors.black45,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    IgnorePointer(
                      child: Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          border: Border.symmetric(
                            horizontal: BorderSide(color: Colors.black45, width: 1.5),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: ElevatedButton(
                    onPressed: () async {

  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('age', selectedAge);


  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => HeightScreen(
        name: widget.name,
        gender: widget.gender,
        age: selectedAge,
      ),
    ),
  );
},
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

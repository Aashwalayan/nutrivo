import 'package:flutter/material.dart';
import 'package:nutrivo/app/home_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MaleBodyFatScreen extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double height;
  final double weight;

  const MaleBodyFatScreen({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.height,
    required this.weight,
  });

  @override
  State<MaleBodyFatScreen> createState() => _MaleBodyFatScreenState();
}

class _MaleBodyFatScreenState extends State<MaleBodyFatScreen> {
  int? selectedIndex;

  final List<Map<String, String>> bodyFatImages = [
    {'image': 'assets/images/bodyfat/male/malebf5-8.png', 'range': '5-8%'},
    {'image': 'assets/images/bodyfat/male/malebf9-12.png', 'range': '9-12%'},
    {'image': 'assets/images/bodyfat/male/malebf13-16.png', 'range': '13-16%'},
    {'image': 'assets/images/bodyfat/male/malebf17-20.png', 'range': '17-20%'},
    {'image': 'assets/images/bodyfat/male/malebf21-25.png', 'range': '21-24%'},
  ];

  void _goToNextScreen() async {
  if (selectedIndex != null) {
    final selectedBodyFat = bodyFatImages[selectedIndex!]['range']!;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('bodyFat', selectedBodyFat);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => HomeScreen(
          name: widget.name,
          gender: widget.gender,
          age: widget.age,
          height: widget.height,
          weight: widget.weight,
          bodyFat: selectedBodyFat,
        ),
      ),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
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
            const SizedBox(height: 60),
            const Text(
              "Your Body Fat %",
              style: TextStyle(fontSize: 34, color: Colors.black87, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Select the image that resembles your body type",
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemCount: bodyFatImages.length,
                itemBuilder: (context, index) {
                  final image = bodyFatImages[index]['image']!;
                  final range = bodyFatImages[index]['range']!;
                  return GestureDetector(
                    onTap: () => setState(() => selectedIndex = index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        border: Border.all(
                          color: selectedIndex == index ? Color(0xFFFF9F1C) : Colors.transparent,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(image, fit: BoxFit.cover),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            range,
                            style: const TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.bottomRight,
              child: ElevatedButton(
                onPressed: selectedIndex != null ? _goToNextScreen : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF9F1C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Next"),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

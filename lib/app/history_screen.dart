import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> history = [];

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString('history');
    if (data != null) {
      final List decoded = json.decode(data);
      setState(() {
        history = decoded.cast<Map<String, dynamic>>();
      });
    }
  }

  Widget _buildHistoryCard(Map<String, dynamic> dayData) {
    final int eaten = dayData['caloriesEaten'] ?? 0;
    final int burned = dayData['caloriesBurned'] ?? 0;
    final int net = eaten - burned;
    final String date = dayData['date'] ?? '';

    return Card(
      color: Colors.grey[850],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 18),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              date,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 8),
            Text(
              'Calories Eaten: $eaten',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            Text(
              'Calories Burned: $burned',
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            Text(
              'Net Calories: ${net >= 0 ? '+' : ''}$net',
              style: const TextStyle(
                  color: Colors.orange,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF121212), Color(0xFF1E1E1E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              child: Text(
                'History',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            Expanded(
              child: history.isEmpty
                  ? const Center(
                      child: Text(
                        "No history yet!",
                        style: TextStyle(color: Colors.white70, fontSize: 20),
                      ),
                    )
                  : ListView.builder(
                      itemCount: history.length,
                      itemBuilder: (context, index) {
                        final dayData = history[index];
                        return _buildHistoryCard(dayData);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

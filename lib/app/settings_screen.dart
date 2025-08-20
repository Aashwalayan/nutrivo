import 'package:flutter/material.dart';
import 'package:nutrivo/user_info_screen/name_input_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Future<void> clearHistory(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('dailyLogs');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('History cleared!')),
    );
  }

  Future<void> resetAllData(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('name');
    await prefs.remove('gender');
    await prefs.remove('age');
    await prefs.remove('height');
    await prefs.remove('weight');
    await prefs.remove('bodyFat');
    await prefs.remove('calorieIntakeGoal');
    await prefs.remove('caloriesBurnedGoal');
    await prefs.remove('dailyLogs');

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('All user data has been reset.')),
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const NameInputScreen()),
      (route) => false,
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Settings',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 32),
              Card(
                color: Colors.grey[850],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  title: const Text(
                    'Clear History',
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: const Icon(Icons.delete, color: Colors.orange),
                  onTap: () => clearHistory(context),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                color: Colors.grey[850],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListTile(
                  title: const Text(
                    'Reset All Data',
                    style: TextStyle(color: Colors.white),
                  ),
                  trailing: const Icon(Icons.restore, color: Colors.orange),
                  onTap: () => resetAllData(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

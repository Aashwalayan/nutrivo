import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TrackerScreen extends StatefulWidget {
  final int intakeGoal;
  final int burnedGoal;
  final int caloriesEaten;
  final int caloriesBurned;

  const TrackerScreen({
    super.key,
    required this.intakeGoal,
    required this.burnedGoal,
    required this.caloriesEaten,
    required this.caloriesBurned,
  });

  @override
  State<TrackerScreen> createState() => _TrackerScreenState();
}

class _TrackerScreenState extends State<TrackerScreen> {
  late int intakeGoal;
  late int burnedGoal;
  late int caloriesEaten;
  late int caloriesBurned;

  @override
  void initState() {
    super.initState();
    intakeGoal = widget.intakeGoal;
    burnedGoal = widget.burnedGoal;
    caloriesEaten = widget.caloriesEaten;
    caloriesBurned = widget.caloriesBurned;
  }

  int get netCalories => caloriesEaten - caloriesBurned;

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('intakeGoal', intakeGoal);
    await prefs.setInt('burnedGoal', burnedGoal);
    await prefs.setInt('caloriesEaten', caloriesEaten);
    await prefs.setInt('caloriesBurned', caloriesBurned);
  }

  void _showGoalDialog(String title, int currentGoal, Function(int) onSetGoal) {
    final controller = TextEditingController(text: currentGoal.toString());
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text('Set $title Goal', style: const TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Calories',
            labelStyle: TextStyle(color: Colors.grey),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white))),
          TextButton(
            onPressed: () {
              final value = int.tryParse(controller.text) ?? currentGoal;
              onSetGoal(value);
              Navigator.pop(context);
            },
            child: const Text('Save', style: TextStyle(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  void _showAddDialog(bool isFood) {
    final caloriesController = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text(isFood ? 'Add Food' : 'Add Exercise', style: const TextStyle(color: Colors.white)),
        content: TextField(
          controller: caloriesController,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Calories',
            labelStyle: TextStyle(color: Colors.grey),
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.white))),
          TextButton(
            onPressed: () {
              final calories = int.tryParse(caloriesController.text) ?? 0;
              setState(() {
                if (isFood) {
                  caloriesEaten += calories;
                } else {
                  caloriesBurned += calories;
                }
                _saveData();
              });
              Navigator.pop(context);
            },
            child: const Text('Add', style: TextStyle(color: Colors.orange)),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalCard({
    required String title,
    required int goal,
    required int progress,
    required Function(int) onSetGoal,
  }) {
    double percent = goal > 0 ? (progress / goal).clamp(0.0, 1.0) : 0.0;

    return Card(
      color: Colors.grey[850],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.white, fontSize: 16)),
            const SizedBox(height: 8),
            Text('$progress / $goal calories',
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: percent,
                minHeight: 10,
                backgroundColor: Colors.white24,
                color: Colors.orange,
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  _showGoalDialog(title, goal, onSetGoal);
                },
                child: const Text('Set Goal'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNetCaloriesCard() {
    final int net = netCalories;
    final String displayValue = net > 0 ? '+$net' : net.toString();

    return Card(
      color: Colors.grey[850],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Text(
            'Net Calories: $displayValue',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAddButtons() {
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () => _showAddDialog(true),
              child: const Text('Add Food'),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[800],
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () => _showAddDialog(false),
              child: const Text('Add Exercise'),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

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
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: screenHeight - 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ======= New top header for consistency =======
                  const Padding(
                    padding: EdgeInsets.only(bottom: 16),
                    child: Text(
                      'Tracker',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // ======= Existing goal & net cards =======
                  _buildGoalCard(
                    title: 'Calorie Intake',
                    goal: intakeGoal,
                    progress: caloriesEaten,
                    onSetGoal: (value) {
                      setState(() {
                        intakeGoal = value;
                        _saveData();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildGoalCard(
                    title: 'Calories Burned',
                    goal: burnedGoal,
                    progress: caloriesBurned,
                    onSetGoal: (value) {
                      setState(() {
                        burnedGoal = value;
                        _saveData();
                      });
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildNetCaloriesCard(),
                  const SizedBox(height: 16),
                  _buildAddButtons(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

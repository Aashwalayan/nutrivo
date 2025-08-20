import 'package:flutter/material.dart';
import 'package:nutrivo/app/history_screen.dart';
import 'package:nutrivo/model/food_models.dart';
import 'package:nutrivo/app/settings_screen.dart';
import 'package:nutrivo/app/tracker_screen.dart';
import 'package:nutrivo/app/dashboard_screen.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double height;
  final double weight;
  final String bodyFat;

  const HomeScreen({
    super.key,
    required this.name,
    required this.gender,
    required this.height,
    required this.age,
    required this.bodyFat,
    required this.weight,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  String _searchQuery = '';
  List<FoodItem> displayedDesserts = deserts;
  List<FoodItem> displayedRecommended = recommendedFoods;

  // Tracker data
  int intakeGoal = 2000;
  int burnedGoal = 500;
  int caloriesEaten = 0;
  int caloriesBurned = 0;

  void _onNavTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _searchFood(String query) {
    setState(() {
      _searchQuery = query.toLowerCase();
      displayedDesserts = deserts
          .where((food) => food.name.toLowerCase().contains(_searchQuery))
          .toList();
      displayedRecommended = recommendedFoods
          .where((food) => food.name.toLowerCase().contains(_searchQuery))
          .toList();
    });
  }

  void _showFoodPopup(FoodItem food) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          food.name,
          style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(food.imagePath, height: 120, fit: BoxFit.cover),
            const SizedBox(height: 8),
            Text('${food.calories} kcal', style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              setState(() {
                caloriesEaten += food.calories; // Update tracker data
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${food.name} added!')),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
            ),
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final margin = 18.0;

    final List<Widget> _screens = [
  const Placeholder(), // Home placeholder
  TrackerScreen(       // Tracker (now index 1)
    intakeGoal: intakeGoal,
    burnedGoal: burnedGoal,
    caloriesEaten: caloriesEaten,
    caloriesBurned: caloriesBurned,
  ),
  DashboardScreen(     // Dashboard (index 2)
    name: widget.name,
    gender: widget.gender,
    age: widget.age,
    height: widget.height,
    weight: widget.weight,
    bodyFat: widget.bodyFat,
  ),
  const HistoryScreen(), // History (we can implement later)
  const SettingsScreen(), // Settings
];

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: SafeArea(
        child: _selectedIndex == 0
            ? Padding(
                padding: EdgeInsets.symmetric(horizontal: margin)
                    .copyWith(bottom: kBottomNavigationBarHeight + 16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Text(
                        'Hey, ${widget.name}',
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 16),
                      // Search bar
                      Container(
                        width: screenWidth - 2 * margin,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.search, color: Colors.grey),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                onChanged: _searchFood,
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                                decoration: const InputDecoration(
                                  hintText: 'Search food...',
                                  hintStyle: TextStyle(color: Colors.grey, fontSize: 12),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Desserts
                      const Text(
                        'Desserts',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: displayedDesserts.length,
                          itemBuilder: (context, index) {
                            final food = displayedDesserts[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 16),
                              child: _FoodCard(
                                food: food,
                                onTap: () => _showFoodPopup(food),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 28),
                      // Recommended
                      const Text(
                        'Recommended',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 160,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: displayedRecommended.length,
                          itemBuilder: (context, index) {
                            final food = displayedRecommended[index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 16),
                              child: _FoodCard(
                                food: food,
                                onTap: () => _showFoodPopup(food),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              )
            : _screens[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.grey[900],
        selectedItemColor: Colors.orangeAccent,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Tracker'),
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class _FoodCard extends StatelessWidget {
  final FoodItem food;
  final VoidCallback onTap;

  const _FoodCard({required this.food, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        decoration: BoxDecoration(
          color: Colors.grey[850],
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.white24,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              child: Image.asset(
                food.imagePath,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              food.name,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white, fontSize: 12),
              textAlign: TextAlign.center,
            ),
            Text('${food.calories} kcal',
                style: const TextStyle(color: Colors.grey, fontSize: 10)),
            const SizedBox(height: 6),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import 'user_info_screen/name_input_screen.dart';
import 'package:nutrivo/app/home_screen.dart';
import 'package:nutrivo/model/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  // Load saved preferences
  final prefs = await SharedPreferences.getInstance();
  final startAtHome = prefs.getBool('hasUserInfo') ?? false;

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: NutrivoApp(startAtHome: startAtHome),
    ),
  );
}

class NutrivoApp extends StatelessWidget {
  final bool startAtHome;

  const NutrivoApp({super.key, required this.startAtHome});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      title: 'Nutrivo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.orange,
        cardColor: Colors.white,
        textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.black87)),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.orange,
        cardColor: Colors.grey[900],
        textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.white70)),
      ),
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: startAtHome
          ? const HomeScreenWrapper()
          : const NameInputScreen(),
    );
  }
}

// Wrapper to pass saved user data to HomeScreen
class HomeScreenWrapper extends StatefulWidget {
  const HomeScreenWrapper({super.key});

  @override
  State<HomeScreenWrapper> createState() => _HomeScreenWrapperState();
}

class _HomeScreenWrapperState extends State<HomeScreenWrapper> {
  String name = '';
  String gender = '';
  int age = 0;
  double height = 0;
  double weight = 0;
  String bodyFat = '';

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      name = prefs.getString('name') ?? '';
      gender = prefs.getString('gender') ?? '';
      age = prefs.getInt('age') ?? 0;
      height = prefs.getDouble('height') ?? 0;
      weight = prefs.getDouble('weight') ?? 0;
      bodyFat = prefs.getString('bodyFat') ?? '';
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
    return HomeScreen(
      name: name,
      gender: gender,
      age: age,
      height: height,
      weight: weight,
      bodyFat: bodyFat,
    );
  }
}

class FoodItem {
  final String name;
  final double weight; // in grams
  final int calories;
  final bool isHeavy; // true = heavy, false = light
  final String imagePath; // path in assets folder

  FoodItem({
    required this.name,
    required this.weight,
    required this.calories,
    required this.isHeavy,
    required this.imagePath,
  });
}

final List<FoodItem> recommendedFoods = [
  FoodItem(
    name: 'Apple',
    weight: 150,
    calories: 80,
    isHeavy: false,
    imagePath: 'assets/food/apple.webp',
  ),
  FoodItem(
    name: 'Banana',
    weight: 120,
    calories: 105,
    isHeavy: false,
    imagePath: 'assets/food/banana.webp',
  ),
  FoodItem(
    name: 'Orange',
    weight: 130,
    calories: 62,
    isHeavy: false,
    imagePath: 'assets/food/orange.webp',
  ),
  FoodItem(
    name: 'Almonds',
    weight: 30,
    calories: 170,
    isHeavy: true,
    imagePath: 'assets/food/almonds.webp',
  ),
  FoodItem(
    name: 'Oats',
    weight: 50,
    calories: 190,
    isHeavy: true,
    imagePath: 'assets/food/oats.webp',
  ),
  FoodItem(
    name: 'Eggs',
    weight: 100,
    calories: 155,
    isHeavy: true,
    imagePath: 'assets/food/eggs.webp',
  ),
  FoodItem(
    name: 'Chicken Breast',
    weight: 200,
    calories: 330,
    isHeavy: true,
    imagePath: 'assets/food/chickenbreast.webp',
  ),
  FoodItem(
    name: 'Salmon',
    weight: 180,
    calories: 360,
    isHeavy: true,
    imagePath: 'assets/food/salmon.webp',
  ),
  FoodItem(
    name: 'Broccoli',
    weight: 100,
    calories: 35,
    isHeavy: false,
    imagePath: 'assets/food/broccoli.webp',
  ),
  FoodItem(
    name: 'Spinach',
    weight: 100,
    calories: 23,
    isHeavy: false,
    imagePath: 'assets/food/spinach.webp',
  ),
  FoodItem(
    name: 'Quinoa',
    weight: 100,
    calories: 120,
    isHeavy: true,
    imagePath: 'assets/food/quinoa.webp',
  ),
  FoodItem(
    name: 'Sweet Potato',
    weight: 150,
    calories: 135,
    isHeavy: true,
    imagePath: 'assets/food/sweetpotato.webp',
  ),
  FoodItem(
    name: 'Greek Yogurt',
    weight: 150,
    calories: 100,
    isHeavy: false,
    imagePath: 'assets/food/greekyogurt.webp',
  ),
  FoodItem(
    name: 'Blueberries',
    weight: 100,
    calories: 57,
    isHeavy: false,
    imagePath: 'assets/food/blueberries.webp',
  ),
  FoodItem(
    name: 'Strawberries',
    weight: 100,
    calories: 32,
    isHeavy: false,
    imagePath: 'assets/food/strawberries.webp',
  ),
  FoodItem(
    name: 'Walnuts',
    weight: 30,
    calories: 200,
    isHeavy: true,
    imagePath: 'assets/food/walnuts.webp',
  ),
  FoodItem(
    name: 'Cottage Cheese',
    weight: 100,
    calories: 98,
    isHeavy: true,
    imagePath: 'assets/food/cottagecheese.webp',
  ),
  FoodItem(
    name: 'Carrots',
    weight: 100,
    calories: 41,
    isHeavy: false,
    imagePath: 'assets/food/carrots.webp',
  ),
  FoodItem(
    name: 'Bell Peppers',
    weight: 100,
    calories: 31,
    isHeavy: false,
    imagePath: 'assets/food/bellpeppers.webp',
  ),
  FoodItem(
    name: 'Brown Rice',
    weight: 150,
    calories: 165,
    isHeavy: true,
    imagePath: 'assets/food/brownrice.webp',
  ),
];

final List<FoodItem> deserts = [
  FoodItem(
    name: 'Fruit Salad',
    weight: 150,
    calories: 120,
    isHeavy: false,
    imagePath: 'assets/food/fruitsalad.webp',
  ),
  FoodItem(
    name: 'Honey Yogurt',
    weight: 120,
    calories: 100,
    isHeavy: false,
    imagePath: 'assets/food/greekyogurthoney.webp',
  ),
  FoodItem(
    name: 'Dark Chocolate',
    weight: 30,
    calories: 170,
    isHeavy: true,
    imagePath: 'assets/food/darkchocolate.webp',
  ),
  FoodItem(
    name: 'Chia Pudding',
    weight: 150,
    calories: 140,
    isHeavy: false,
    imagePath: 'assets/food/chiapudding.webp',
  ),
  FoodItem(
    name: 'Banana Oat',
    weight: 40,
    calories: 130,
    isHeavy: false,
    imagePath: 'assets/food/bananaoatcookies.webp',
  ),
];

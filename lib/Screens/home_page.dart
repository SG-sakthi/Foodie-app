import 'package:flutter/material.dart';
import 'package:foodapp/Screens/cartPage.dart';
import 'package:foodapp/constants/appColors.dart';
import 'package:foodapp/widgets/foodCards.dart';
import 'package:foodapp/widgets/titleWidget.dart';
import 'package:google_fonts/google_fonts.dart';

import '../Models/Meal.dart';
import '../services/mealdb_apiservice.dart';
import '../widgets/buildCategoryCards.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isLoading = true;
  int selectedCategory = 0;

  final List<String> categories = [
    "Foods",
    "Drinks",
    "Snacks",
    "Sauces",
    "Coffees",
  ];

  final Map<String, List<Meal>> categoryMeals = {};

  List<Meal> get currentMeals => categoryMeals[categories[selectedCategory]] ?? [];

  @override
  void initState() {
    super.initState();
    loadAllCategories();
  }

  Future<void> loadAllCategories() async {
    try {
      final results = await Future.wait([
        SpoonacularService.searchFoods("pizza"),
        SpoonacularService.searchFoods("juice"),
        SpoonacularService.searchFoods("snack"),
        SpoonacularService.searchFoods("sauce"),
        SpoonacularService.searchFoods("coffee"),
      ]);
      setState(() {
        categoryMeals["Foods"] = results[0];
        categoryMeals["Drinks"] = results[1];
        categoryMeals["Snacks"] = results[2];
        categoryMeals["Sauces"] = results[3];
        categoryMeals["Coffees"] = results[4];
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error: $e");

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        backgroundColor: AppColor.background,
        leading: const Padding(
          padding: EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: AppColor.background,
            child: Icon(Icons.person),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const Cartpage(),
                ),
              );
            },
            icon: const Icon(Icons.shopping_cart_outlined),
            color: AppColor.textSecondary,
          ),
        ],
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 15,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Delicious\nfood for you",
                  style: GoogleFonts.calSans(
                    textStyle: const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),

            TextField(
              decoration: InputDecoration(
                hintText: "Search food, restaurants...",
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  size: 28,
                ),
                filled: true,
                fillColor: const Color(0xFFEFEEEE),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategory = index;
                      });
                    },
                    child: buildCategoryCard(
                      categories[index],
                      selectedCategory == index,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: [
                  titleName(categories[selectedCategory]),

                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: currentMeals.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.78, // adjust if needed
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final meal = currentMeals[index];

                      return FoodCards(
                        image: meal.image,
                        foodName: meal.name,
                        price: "200",
                        vegetarian: meal.vegetarian,
                      );
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
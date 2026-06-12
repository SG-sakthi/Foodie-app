import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/appColors.dart';

class FoodCards extends StatelessWidget {
  final String foodName;
  final String image;
  final String price;
  final bool vegetarian;

  const FoodCards({
    super.key,
    required this.foodName,
    required this.image,
    required this.price,
    required this.vegetarian,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // IMPORTANT
        children: [
          const SizedBox(height: 10),

          Container(
            width: 90,
            height: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade100,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(image, fit: BoxFit.cover),
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              foodName,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
              color: vegetarian ? Colors.green[100] : Colors.red[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              vegetarian ? "Veg" : "Non-Veg",
              style: TextStyle(
                fontSize: 11,
                color: vegetarian ? Colors.green : Colors.red,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("₹$price",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                const Icon(Icons.arrow_circle_right_sharp, size: 25 ,color: AppColor.primary,),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

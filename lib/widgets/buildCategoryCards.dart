import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/appColors.dart';

Widget buildCategoryCard(
    String title,
    bool isSelected,
    ) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 20),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: GoogleFonts.calSans(
            textStyle: TextStyle(
              color: isSelected
                  ? AppColor.primary
                  : AppColor.textSecondary,

              fontSize: 16,
            )
          ),

          ),
        const SizedBox(height: 4),
        if (isSelected)
          Container(
            width: 30,
            height: 2,
            decoration: BoxDecoration(
              color: AppColor.primary,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

      ],
    ),
  );
}
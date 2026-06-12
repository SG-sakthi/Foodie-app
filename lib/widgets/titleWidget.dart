import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/appColors.dart';

Widget titleName(String title){
  return Padding(
    padding: const EdgeInsets.all(17.0),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(title,
          style:GoogleFonts.calSans(
            textStyle: TextStyle(
                color: AppColor.textSecondary,
                fontSize: 14,
                fontWeight: FontWeight.w100

            ),
          )),
    ),
  );
}
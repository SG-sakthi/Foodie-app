import 'package:elegant_nav_bar/elegant_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:foodapp/Screens/favorites.dart';
import 'package:foodapp/Screens/home_page.dart';
import 'package:foodapp/Screens/reorder.dart';
import 'package:foodapp/Screens/userProfile.dart';
import 'package:foodapp/constants/appColors.dart';

class BottomNavigationScreen extends StatefulWidget {
  const BottomNavigationScreen({super.key});
  @override
  @override
  State<BottomNavigationScreen> createState() =>
      _BottomNavigationScreenState();
}
class _BottomNavigationScreenState
    extends State<BottomNavigationScreen> {
  int currentIndex =0;
  final List<Widget>pages =[
    const HomePage(),
    const Favorites(),
    const UserProfile(),
    const Reorder(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index:currentIndex,
        children: pages,
      ),
      bottomNavigationBar: ElegantBottomNavigationBar(
        backgroundColor: AppColor.background,
        indicatorColor: Colors.deepOrange,
        indicatorShape: IndicatorShape.bar,
        selectedItemColor: Colors.deepOrange,
        selectedLabelStyle: TextStyle(color: Colors.orange),
          unselectedItemColor: Colors.grey,
          currentIndex: currentIndex,
          onTap: (index){
            setState(() {
              currentIndex =index;
            });
          },
        items: [
          NavigationItem(
            label: '',
            iconWidget: Icon(Icons.home,),
          ),
          NavigationItem(
            label: '',
            iconWidget: Icon(Icons.favorite_border),
          ),
          NavigationItem(
            label: '',
            iconWidget: Icon(Icons.person),
          ),
          NavigationItem(
            label: '',
            iconWidget: Icon(Icons.replay_5),
          ),
        ],
      ),
    );
  }
}

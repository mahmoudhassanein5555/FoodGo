import 'package:flutter/material.dart';
import 'package:foodgo/favorites.dart';
import 'package:foodgo/home.dart';
import 'package:foodgo/profile.dart';
import 'package:foodgo/settings.dart';
import 'package:water_drop_nav_bar/water_drop_nav_bar.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final Color navigationBarColor = const Color.fromARGB(255, 241, 238, 238);
  late PageController pageController;
  int selectedIndex = 0;
  @override
  void initState() {
    super.initState();
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: pageController,
        children: <Widget>[
          Container(alignment: Alignment.center, child: const Home()),
          Container(alignment: Alignment.center, child: const Favorites()),
          Container(alignment: Alignment.center, child: const Progile()),
          Container(alignment: Alignment.center, child: const Settings()),
        ],
      ),
      bottomNavigationBar: SizedBox(
        height: height * 0.086,
        child: ClipRRect(
          clipBehavior: Clip.antiAlias,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
          child: WaterDropNavBar(
            waterDropColor: const Color(0xFFF02C3C),
            backgroundColor: navigationBarColor,
            onItemSelected: (int index) {
              setState(() {
                selectedIndex = index;
              });
              pageController.animateToPage(
                selectedIndex,
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOutQuad,
              );
            },
            selectedIndex: selectedIndex,
            barItems: <BarItem>[
              BarItem(
                filledIcon: Icons.home,
                outlinedIcon: Icons.home_outlined,
              ),
              BarItem(
                filledIcon: Icons.favorite_rounded,
                outlinedIcon: Icons.favorite_border_rounded,
              ),
              BarItem(
                filledIcon: Icons.person_2,
                outlinedIcon: Icons.person_2_outlined,
              ),
              BarItem(
                filledIcon: Icons.settings_applications,
                outlinedIcon: Icons.settings_applications_outlined,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shoes_ul/details_page.dart';

class BnbPage extends StatefulWidget {
  const BnbPage({super.key});

  @override
  State<BnbPage> createState() => _BnbPageState();
}

class _BnbPageState extends State<BnbPage> {
  List<Widget> pages = [
    HomePage2(),
    LeaderboardPage(),
    ProfilePage(),
  ];
  int activePages = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[activePages],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        onTap: (value) {
          activePages = value;
          setState(() {});
        },
        currentIndex: activePages,
        items: [
          BottomNavigationBarItem(
            icon: Image.asset("home.png"),
            activeIcon: Image.asset("activehome.png"),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("progres.png"),
            activeIcon: Image.asset("activeprogres.png"),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("profile.png"),
            activeIcon: Image.asset("activeprofile.png"),
            label: "",
          ),
        ],
      ),
    );
  }
}

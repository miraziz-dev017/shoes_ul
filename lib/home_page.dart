import 'package:flutter/material.dart';
import 'package:shoes_ul/all_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 6, // TAB SONI BILAN BIR XIL
      child: Scaffold(
        backgroundColor: Color(0xffFFFFFF),
        appBar: AppBar(
          backgroundColor: Color(0xffffffff),
          elevation: 0,
          title: Text(
            "Shoes",
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 22,
            ),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(55),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10), // 100 emas!
              child: Container(
                height: 45,
                margin: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: Color(0xffE5E5E5),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: TabBar(
                  isScrollable: true,
                  indicatorSize: TabBarIndicatorSize.tab,
                  dividerColor: Colors.transparent,
                  labelColor: Color(0xffF4F4F4),
                  unselectedLabelColor: Colors.grey,
                  labelStyle: TextStyle(fontWeight: FontWeight.w600),
                  unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
                  indicator: BoxDecoration(
                    color: Colors.black, // active tab background
                    borderRadius: BorderRadius.circular(30),
                  ),
                  tabs: [
                    Tab(text: "All"),
                    Tab(text: "Air Max"),
                    Tab(text: "Presto"),
                    Tab(text: "Huarache"),
                    Tab(text: "More"),
                    Tab(text: "Air Max 2"),
                  ],
                ),
              ),
            ),
          ),
        ),
        body: TabBarView(
          children: [
            AllPage(),
            Center(child: Text("Air Max bo‘limi", style: _style())),
            Center(child: Text("Presto bo‘limi", style: _style())),
            Center(child: Text("Huarache bo‘limi", style: _style())),
            Center(child: Text("More bo‘limi", style: _style())),
            Center(child: Text("Air Max 2 bo‘limi", style: _style())),
          ],
        ),
      ),
    );
  }
}

TextStyle _style() => const TextStyle(
  fontSize: 20,
  fontWeight: FontWeight.bold,
  color: Colors.black87,
);

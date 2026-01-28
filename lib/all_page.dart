import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class AllPage extends StatefulWidget {
  const AllPage({super.key});

  @override
  State<AllPage> createState() => _AllPageState();
}

class _AllPageState extends State<AllPage> {
  List<String> title = [
    "Undercover React Presto",
    "Air Zoom Pegasus 37",
  ];
  List<String> subtitle = [
    "₹12,797",
    "₹9,995",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: 16,
            top: 16,
          ),
          child: Column(
            children: [
              CarouselSlider(
                items: [
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(30),
                      child: Image.asset(
                        "airmax_97.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(30),
                      child: Image.asset(
                        "airpresto_buy_you.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    width: double.infinity,
                    child: ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(30),
                      child: Image.asset(
                        "kd13_ep.png",
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
                options: CarouselOptions(
                  height: 330,
                  aspectRatio: 16 / 9,
                  viewportFraction: 0.78,
                  initialPage: 0,
                  enableInfiniteScroll: true,
                  reverse: false,
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 10),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastEaseInToSlowEaseOut,
                  enlargeCenterPage: false,
                  enlargeFactor: 0.2,
                  scrollDirection: Axis.horizontal,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20, left: 20),
                child: Divider(),
              ),
              Container(
                height: 90,
                width: double.infinity,
                child: Center(
                  child: ListTile(
                    leading: Image.asset(
                      "assets/blueshoes2.png",
                    ),
                    title: Text(
                      "Undercover React Presto",
                    ),
                    subtitle: Text(
                      "₹12,797",
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20, left: 20),
                child: Divider(),
              ),
              Container(
                height: 90,
                width: double.infinity,
                child: Center(
                  child: ListTile(
                    leading: Image.asset(
                      "assets/nike.png",
                    ),
                    title: Text(
                      "Undercover React Presto",
                    ),
                    subtitle: Text(
                      "₹9,995",
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(right: 20, left: 20),
                child: Divider(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

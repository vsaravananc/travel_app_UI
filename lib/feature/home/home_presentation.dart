import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learningios/feature/home/widgets/filter_widget.dart';
import 'package:learningios/feature/home/widgets/products_widget.dart';
import 'package:learningios/feature/home/widgets/search_widget.dart';
import 'package:sliding_clipped_nav_bar/sliding_clipped_nav_bar.dart';

class HomePresentation extends StatefulWidget {
  const HomePresentation({super.key});

  @override
  State<HomePresentation> createState() => _HomePresentationState();
}

class _HomePresentationState extends State<HomePresentation>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slideTransition;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    slideTransition = Tween<Offset>(begin: Offset(0, 0.1), end: Offset(0, 0))
        .animate(
          CurvedAnimation(parent: animationController, curve: Curves.linear),
        );

    animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        scrolledUnderElevation: 8.0,
        title: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .start,
          children: [
            Text(
              "Hi, David 👋",
              style: TextStyle(
                fontSize: 20,
                fontWeight: .w600,
                fontFamily: 'poppin',
              ),
            ),
            Text(
              "Explore the world",
              style: TextStyle(
                color: Colors.grey.shade500,
                fontSize: 18,
                fontFamily: 'poppin',
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const .only(right: 10.0),
            child: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/images/profile.png"),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const .symmetric(horizontal: 12.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 10,
            children: [
              SearchWidget(key: ValueKey('Search_widget')),
              FilterWidget(key: ValueKey('Filter_widget')),
              SlideTransition(
                position: slideTransition,
                child: ProductsWidget(key: ValueKey('Products_widget')),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SlidingClippedNavBar(
        backgroundColor: Colors.white,
        onButtonPressed: (index) {},
        iconSize: 30,
        activeColor: Color(0Xff0172B2),
        selectedIndex: 0,
        barItems: [
          BarItem(icon: CupertinoIcons.home, title: 'Home'),
          BarItem(icon: CupertinoIcons.time, title: 'Booking'),
          BarItem(icon: CupertinoIcons.heart, title: 'Favroites'),
          BarItem(icon: CupertinoIcons.person, title: 'Profile'),
        ],
      ),
    );
  }
}

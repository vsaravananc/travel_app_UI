import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:learningios/feature/home/home_presentation.dart';

class SplashPresentation extends StatefulWidget {
  const SplashPresentation({super.key});

  @override
  State<SplashPresentation> createState() => _SplashPresentationState();
}

class _SplashPresentationState extends State<SplashPresentation> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () => navToNextScreen());
  }

  void navToNextScreen() => Navigator.pushReplacement(
    context,
    CupertinoPageRoute(
      
      builder: (c) => HomePresentation(key: ValueKey('home_screen')),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: .infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0Xff0172B2), Color(0Xff001645)],
            begin: .topCenter,
            end: .bottomCenter,
          ),
        ),
        child: Column(
          mainAxisSize: .max,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          spacing: 10,
          children: [
            Row(
              crossAxisAlignment: .center,
              mainAxisSize: .min,
              children: [
                Text(
                  "Travel ",
                  style: TextStyle(
                    fontFamily: 'lobster',
                    color: Color(0XffFFFFFF),
                    fontSize: 30,
                    fontWeight: .w800,
                  ),
                ),
                Image.asset('assets/images/global.png', height: 25, width: 25),
              ],
            ),
            Text(
              "Find Your Dream\nDestination With Us",
              textAlign: .center,
              style: TextStyle(
                height: 1.2,
                color: Color(0XffFFFFFF),
                fontSize: 16,
                fontWeight: .w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

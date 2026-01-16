import 'package:flutter/material.dart';
import 'package:learningios/feature/splash/splash_presentation.dart';

void main(){
  runApp(const MyApp(key: ValueKey('entery_point'),));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPresentation(
        key: ValueKey("splash_screen"),
      ),
    );
  }
}
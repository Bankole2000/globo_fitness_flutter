import 'package:flutter/material.dart';
import 'package:globo_fitness/screens/intro_screen.dart';
import 'package:globo_fitness/screens/sessions_screen.dart';
import 'package:globo_fitness/screens/weather_screen.dart';
import './screens/bmi_screen.dart';

void main() => runApp(const GlobeApp());

class GlobeApp extends StatelessWidget {
  const GlobeApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(primarySwatch: Colors.blueGrey),
        routes: {
          '/': (context) => const IntroScreen(),
          '/bmi': (context) => const BmiScreen(),
          '/weather': (context) => const WeatherScreen(),
          '/training': (context) => const SessionsScreen(),
        },
        initialRoute: '/');
    // home: const IntroScreen());
  }
}

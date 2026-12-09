import 'package:flutter/material.dart';
import 'my_layout.dart';
import 'detail_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // home: const MyLayout(),
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.lime)),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case "/":
            return MaterialPageRoute(builder: (context) => const MyLayout());
          case "/detail":
            return MaterialPageRoute(
              builder: (context) => const DetailScreen(),
              settings: settings,
            );
          default:
            return MaterialPageRoute(
              builder: (context) => const Center(child: Text("No Route Found")),
            );
        }
      },
    );
  }
}
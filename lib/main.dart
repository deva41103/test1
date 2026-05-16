import 'package:flutter/material.dart';
import 'package:new1/provider.dart';
import 'package:provider/provider.dart';

import 'home_view.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CounterProvider(),
      child: const MyApp(),
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MyHomeScreen(),
    );
  }
}




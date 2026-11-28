import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'SeriesProvider.dart';
import 'series_list_screen.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => SeriesProvider(),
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
      title: 'Series App',
      home: const SeriesListScreen(),
    );
  }
}

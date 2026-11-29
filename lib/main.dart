import "package:flutter/material.dart";
import 'package:flutter_bloc/flutter_bloc.dart' show Bloc;

import 'core/bloc/app_bloc_observer.dart';
import 'features/counter/view/counter_page.dart';

void main() {
  Bloc.observer = AppBlocObserver();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Cubit Counter",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const CounterPage(),
    );
  }
}

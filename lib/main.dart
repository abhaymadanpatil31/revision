import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:topicrevision/features/movies/presentation/bindings/product_binding.dart';
import 'package:topicrevision/features/movies/presentation/pages/getx_product_page.dart';

import 'core/bloc/app_bloc_observer.dart';

void main() {
  Bloc.observer = AppBlocObserver();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: "/getx-products",
      getPages: [
        GetPage(
          name: '/getx-products',
          page: () => GetxProductPage(),
          binding: ProductBinding(),
        ),
      ],
    );
  }
}

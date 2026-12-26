import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:topicrevision/core/bloc/app_bloc_observer.dart';
import 'package:topicrevision/core/network/dio_client.dart';
import 'package:topicrevision/features/products/data/repositories/product_repository_impl.dart';
import 'package:topicrevision/features/products/presentation/bloc/product_bloc.dart';

import 'features/products/data/datasources/product_remote_data_source.dart';
import 'features/products/presentation/pages/product_page.dart';

void main() {
  Bloc.observer = AppBlocObserver();
  final dioClient = DioClient();
  final Dio dio = dioClient.dio;
  final remoteDataSource = ProductRemoteDataSource(dio);
  final productRepository = ProductRepositoryImpl(remoteDataSource);
  runApp(MyApp(productRepository: productRepository));
}

class MyApp extends StatelessWidget {
  final ProductRepositoryImpl productRepository;
  const MyApp({super.key, required this.productRepository});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProductBloc(productRepository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const ProductPage(),
      ),
    );
  }
}

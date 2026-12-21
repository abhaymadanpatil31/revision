import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:topicrevision/features/products/presentation/bloc/product_bloc.dart";
import "package:topicrevision/features/products/presentation/bloc/product_state.dart";

import "../bloc/product_event.dart";

class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(const ProductFetchRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Products")),
      body: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          if (state.isLoading) {
            return CircularProgressIndicator();
          }
          return RefreshIndicator(
            onRefresh: () async {
              context.read<ProductBloc>().add(const ProductRefreshRequested());
            },
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
              ),
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final produduct = state.products[index];
                return Card(
                  child: Column(
                    children: [
                      Image.network(produduct.thumbnail),
                      Text(produduct.title),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

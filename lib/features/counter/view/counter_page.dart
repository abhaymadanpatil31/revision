import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";

import "../bloc/counter_bloc.dart";
import "../bloc/counter_event.dart";

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CounterBloc(),
      child: Scaffold(
        appBar: AppBar(title: Text("Counter App")),
        body: Center(
          child: BlocBuilder<CounterBloc, int>(
            buildWhen: (context, count) {
              return count % 2 == 0;
            },
            builder: (context, count) {
              return Text(
                "Counter Value: $count",
                style: TextStyle(fontSize: 24),
              );
            },
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            FloatingActionButton(
              heroTag: "CounterIncrement",
              onPressed: () {
                context.read<CounterBloc>().add(CounterIncremented());
              },
            ),
            SizedBox(height: 8),
            FloatingActionButton(
              heroTag: "OnDecrement",
              onPressed: () {
                context.read<CounterBloc>().add(CounterDecremented());
              },
            ),
          ],
        ),
      ),
    );
  }
}

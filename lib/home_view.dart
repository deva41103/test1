import 'package:flutter/material.dart';
import 'package:new1/provider.dart';
import 'package:provider/provider.dart';

class MyHomeScreen extends StatelessWidget {
  const MyHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
      ),

      body: Center(
        child: Consumer<CounterProvider>(
          builder: (context, provider, child) {
            return Text(
              provider.count.toString(),
              style: const TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            );
          },
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [

          // Increment Button
          FloatingActionButton(
            heroTag: "inc",
            onPressed: () {
              context.read<CounterProvider>().increment();
            },
            child: const Icon(Icons.add),
          ),

          const SizedBox(height: 10),

          // Decrement Button
          FloatingActionButton(
            heroTag: "dec",
            onPressed: () {
              context.read<CounterProvider>().decrement();
            },
            child: const Icon(Icons.remove),
          ),

          const SizedBox(height: 10),

          // Reset Button
          FloatingActionButton(
            heroTag: "reset",
            onPressed: () {
              context.read<CounterProvider>().reset();
            },
            child: const Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}

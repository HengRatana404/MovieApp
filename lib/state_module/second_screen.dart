import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_logic.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Screen"),
        actions: [
          IconButton(
            onPressed: () {
              context.read<CounterLogic>().decrease();
            },
            icon: Icon(Icons.remove),
          ),
          IconButton(
            onPressed: () {
              context.read<CounterLogic>().increase();
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
      body: Center(
        child: Text(
          "Flutter is an open-source UI software development toolkit created by Google for building natively compiled applications for mobile, web, desktop, and embedded devices from a single codebase.",
          style: TextStyle(
            fontSize: 17 + context.watch<CounterLogic>().counter.toDouble(),
          ),
        ),
      ),
    );
  }
}

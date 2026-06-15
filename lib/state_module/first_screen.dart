import 'package:flutter/material.dart';
import 'second_screen.dart';
import 'counter_logic.dart';
import 'package:provider/provider.dart';
import 'theme_logic.dart';

class FirstScreen extends StatefulWidget {
   const FirstScreen({super.key});

  @override
  State<FirstScreen> createState() => _FirstScreenState();
}

class _FirstScreenState extends State<FirstScreen> {
  int _counter = 0;

  @override
  Widget build(BuildContext context) {
    _counter = Provider.of<CounterLogic>(context).counter;
    bool dark = context.watch<ThemeLogic>().dark; 

    return Scaffold(
      appBar: AppBar(
        title: Text("First Screen"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeLogic>().toggleDark();

            },
            icon: Icon(dark ? Icons.light_mode : Icons.dark_mode),
          ),
          IconButton(
            onPressed: () {
              //setState(() {
                //_counter--;
              //});
              context.read<CounterLogic>().decrease();
            },
            icon: Icon(Icons.remove),
          ),
          IconButton(
            onPressed: () {
              //setState(() {
                //_counter++;
              //});
              context.read<CounterLogic>().increase();
            },
            icon: Icon(Icons.add),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => SecondScreen()));
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: Center(child: Text(
        "Flutter is an open-source UI software development toolkit created by Google for building natively compiled applications for mobile, web, desktop, and embedded devices from a single codebase.",
        style: TextStyle(fontSize:17+ _counter.toDouble()),
      )),
    );
  }
}

import 'package:flutter/material.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  @override
  Widget build(BuildContext context) {
    final profile =
        "https://image.shutterstock.com/image-photo/portrait-handsome-smiling-young-man-260nw-1814606621.jpg";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Screen"),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              ClipOval(
                child: Image.network(
                  profile,
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.dark_mode),
                  title: const Text("Change Theme"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.language),
                  title: const Text("Change Language"),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.developer_mode),
                  title: const Text("Developers"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

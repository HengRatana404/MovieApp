import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'dark_logic.dart';
import 'gridstyle_logic.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  @override
  Widget build(BuildContext context) {
    final pic =
        "https://i.pinimg.com/236x/28/a8/a9/28a8a944f31ade44d80fa3e02ffe280f.jpg";

    bool dark = context.watch<DarkLogic>().dark;
    bool isGridStyle = context.watch<GridStyleLogic>().isGridStyle;

    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        padding: const EdgeInsets.all(8),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: CircleAvatar(
              radius: 70,
              backgroundImage: NetworkImage(pic),
            ),
          ),
          const Divider(),
          Card(
            child: ListTile(
              leading: const Icon(Icons.lightbulb),
              title: Text("Switched to ${dark ? "Dark" : "Light"} Mode"),
              trailing: Icon(dark ? Icons.dark_mode : Icons.light_mode),
              onTap: () {
                context.read<DarkLogic>().toggleDark();
              },
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.style),
              title: Text(
                "Switched to ${isGridStyle ? "Grid" : "List"} Style",
              ),
              trailing: Icon(isGridStyle ? Icons.grid_view : Icons.list),
              onTap: () {
                context.read<GridStyleLogic>().toggleStyle();
              },
            ),
          ),
        ],
      ),
    );
  }
}

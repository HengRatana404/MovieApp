import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';
import 'movie_screen.dart';
import 'people_screen.dart';
import 'product_screen.dart';
import 'search_screen.dart';
import 'setting_screen.dart';

class ParentScreen extends StatefulWidget {
  const ParentScreen({super.key});

  @override
  State<ParentScreen> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreen> {
  @override
  Widget build(BuildContext context) {
    return PersistentTabView(
      backgroundColor: const Color(0xFFFDF6F7),
      tabs: [
        PersistentTabConfig(
          screen: const ProductScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.home),
            title: "Home",
            activeForegroundColor: const Color(0xFFB04C63),
            activeColorSecondary: const Color(0xFFE8BBC4),
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const MovieScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.movie),
            title: "Movie",
            activeForegroundColor: const Color(0xFFB04C63),
            activeColorSecondary: const Color(0xFFE8BBC4),
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const PeopleScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.people),
            title: "People",
            activeForegroundColor: const Color(0xFFB04C63),
            activeColorSecondary: const Color(0xFFE8BBC4),
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const SearchScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.search),
            title: "Search",
            activeForegroundColor: const Color(0xFFB04C63),
            activeColorSecondary: const Color(0xFFE8BBC4),
            inactiveForegroundColor: Colors.grey,
          ),
        ),
        PersistentTabConfig(
          screen: const SettingsScreen(),
          item: ItemConfig(
            icon: const Icon(Icons.settings),
            title: "Settings",
            activeForegroundColor: const Color(0xFFB04C63),
            activeColorSecondary: const Color(0xFFE8BBC4),
            inactiveForegroundColor: Colors.grey,
          ),
        ),
      ],
      navBarBuilder: (navBarConfig) => Style2BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: NavBarDecoration(
          color: const Color(0xFFF6E4E7),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
          boxShadow: [
            const BoxShadow(
              color: Color.fromRGBO(0, 0, 0, 0.06),
              blurRadius: 12,
              offset: Offset(0, -3),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:shopora/screens/cart.dart';
import 'package:shopora/screens/homescreen.dart';
import 'package:shopora/screens/profile.dart';
import 'package:shopora/screens/searchpage.dart';
import 'package:shopora/screens/wishlist.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const HomeScreen(),
    const SearchPage(),
    const WishList(),
    const CartPage(),
    const Profile(),
    

  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
  margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(24),
    boxShadow: [
      BoxShadow(
        color: Colors.black,
        blurRadius: 20,
        offset: const Offset(0, 8),
      ),
    ],
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(24),
    child: NavigationBar(
      height: 75,

      backgroundColor: Colors.white,

      elevation: 0,

      indicatorColor: Colors.blue.shade50,

      labelBehavior:
          NavigationDestinationLabelBehavior.onlyShowSelected,

      selectedIndex: _selectedIndex,

      onDestinationSelected: (index) {
        setState(() {
          _selectedIndex = index;
        });
      },

      destinations: [
        NavigationDestination(
          icon: Icon(
            Icons.home_outlined,
            color: Colors.grey.shade600,
          ),
          selectedIcon: Icon(
            Icons.home_rounded,
            color: Colors.blue.shade700,
          ),
          label: 'Home',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.search_rounded,
            color: Colors.grey.shade600,
          ),
          selectedIcon: Icon(
            Icons.search,
            color: Colors.blue.shade700,
          ),
          label: 'Search',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.favorite_border,
            color: Colors.grey.shade600,
          ),
          selectedIcon: Icon(
            Icons.favorite,
            color: Colors.red.shade400,
          ),
          label: 'Wishlist',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.shopping_bag_outlined,
            color: Colors.grey.shade600,
          ),
          selectedIcon: Icon(
            Icons.shopping_bag,
            color: Colors.blue.shade700,
          ),
          label: 'Cart',
        ),

        NavigationDestination(
          icon: Icon(
            Icons.person_outline,
            color: Colors.grey.shade600,
          ),
          selectedIcon: Icon(
            Icons.person,
            color: Colors.blue.shade700,
          ),
          label: 'Profile',
        ),
      ],
    ),
  ),
),
    );
  }
}

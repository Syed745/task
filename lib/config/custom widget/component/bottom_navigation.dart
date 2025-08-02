// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

import '../../../view/home/categories_view/categories_view.dart';
import '../../../view/home/favorite_screen/favorite_screen.dart';
import '../../../view/home/favorite_screen/widget/favorite_manager.dart';
import '../../../view/home/home_screen.dart';
import '../../../view/home/profile/user_profile.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottomNavigationState();
}

class _BottomNavigationState extends State<BottomNavigation> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    ProductScreen(),
    CategoriesScreen(),
    FavouritesScreen(
      favourites: FavouriteManager.favourites,
    ),
    UserProfile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: Colors.black,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey[500],
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Products',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view),
            label: 'Categories',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favourites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Self Events',
          ),
        ],
      ),
    );
  }
}

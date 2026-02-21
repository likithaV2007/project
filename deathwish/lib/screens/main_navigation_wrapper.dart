import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'home_screen.dart';
import 'shared_wishes_screen.dart';
import 'profile_screen.dart';
import 'death_wish_list_screen.dart';
import 'bucket_list_screen.dart';
import 'goals_screen.dart';
import 'todo_list_screen.dart';

class MainNavigationWrapper extends StatefulWidget {
  final int initialIndex;
  
  const MainNavigationWrapper({super.key, this.initialIndex = 0});

  @override
  State<MainNavigationWrapper> createState() => _MainNavigationWrapperState();
}

class _MainNavigationWrapperState extends State<MainNavigationWrapper> {
  late int _selectedIndex;
  int _currentSubScreen = 0; // 0: home, 1: death wish, 2: bucket list, 3: goals, 4: todo

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      _currentSubScreen = 0; // Reset to home when switching main tabs
    });
  }

  void _navigateToSubScreen(int subScreen) {
    setState(() {
      _currentSubScreen = subScreen;
    });
  }

  Widget _getCurrentScreen() {
    if (_selectedIndex == 0) {
      // Home tab screens
      switch (_currentSubScreen) {
        case 1: return const DeathWishListScreen();
        case 2: return const BucketListScreen();
        case 3: return const GoalsScreen();
        case 4: return const TodoListScreen();
        default: return HomeScreen(showAppBar: false, onNavigate: _navigateToSubScreen);
      }
    } else if (_selectedIndex == 1) {
      return const SharedWishesScreen(showAppBar: true);
    } else {
      return const ProfileScreen(showAppBar: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _getCurrentScreen(),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.share),
            label: 'Shared',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
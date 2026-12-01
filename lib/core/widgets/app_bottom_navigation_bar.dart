import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../constants/app_constants.dart';

enum AppNavigationItem {
  campos,
  login,
}

class AppBottomNavigationBar extends StatelessWidget {
  final AppNavigationItem currentItem;

  const AppBottomNavigationBar({
    super.key,
    required this.currentItem,
  });

  static const Color _primaryPurple = Color(0xFF2D93A5);

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
        currentIndex: currentItem.index,
        type: BottomNavigationBarType.fixed,
        backgroundColor: _primaryPurple,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black87,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.queue_music_outlined),
            label: 'Campos',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Login',
          ),
        ],
        onTap: (index) {
          final selectedItem = AppNavigationItem.values[index];

          switch (selectedItem) {
            case AppNavigationItem.campos:
              context.go(AppConstants.routeHome);
              break;
            case AppNavigationItem.login:
              context.go(AppConstants.routeLogin);
              break;
          }
        },
      );
    }   
}
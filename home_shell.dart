import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'chat_screen.dart';
import 'photo_studio_screen.dart';
import 'radar_screen.dart';
import 'offline_hub_screen.dart';
import 'about_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ChatScreen(),
    PhotoStudioScreen(),
    RadarScreen(),
    OfflineHubScreen(),
    AboutScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        indicatorColor: AppTheme.turquoise.withOpacity(0.18),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'الشات'),
          NavigationDestination(icon: Icon(Icons.auto_fix_high), label: 'الصور'),
          NavigationDestination(icon: Icon(Icons.radar), label: 'الرادار'),
          NavigationDestination(icon: Icon(Icons.offline_bolt_outlined), label: 'أوفلاين'),
          NavigationDestination(icon: Icon(Icons.info_outline), label: 'عن التطبيق'),
        ],
      ),
    );
  }
}

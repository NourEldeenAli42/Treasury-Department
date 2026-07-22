import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Demo')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text('Navigation Drawer'),
            ),
            ListTile(
              title: Text('الرئيسية'),
              onTap: () {
                Navigator.pop(context);
                context.go('/'); // Navigate to HomeView using GoRouter
              },
            ),
            ListTile(
              title: Text('إدارة الطلاب'),
              onTap: () {
                Navigator.pop(context);
                context.go(
                  '/students',
                ); // Navigate to ProfileView using GoRouter
              },
            ),
            ListTile(
              title: Text('Settings'),
              onTap: () {
                // Handle navigation to Settings
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: navigationShell,
    );
  }
}

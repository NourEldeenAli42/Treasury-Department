import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainScreen extends StatelessWidget {
  final StatefulNavigationShell navigationShell;
  const MainScreen({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Demo')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).primaryColor,
                    Theme.of(context).colorScheme.secondary,
                  ],
                ),
              ),
              child: Image.asset('assets/UniLogo.png', width: 100, height: 100),
            ),
            ListTile(
              leading: Icon(
                Icons.home,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: const Text('الرئيسية'),
              onTap: () {
                Navigator.pop(context);
                context.go('/'); // Navigate to HomeView using GoRouter
              },
            ),
            ListTile(
              leading: Icon(
                Icons.school,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: const Text('إدارة الطلاب'),
              onTap: () {
                Navigator.pop(context);
                context.go(
                  '/students',
                ); // Navigate to ProfileView using GoRouter
              },
            ),
            ListTile(
              leading: Icon(
                Icons.account_balance,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: const Text('التعاملات المالية'),
              onTap: () {
                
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

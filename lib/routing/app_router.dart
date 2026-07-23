import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:treasury_department/controllers/student_search/bloc/student_search_bloc.dart';
import 'package:treasury_department/views/home_view.dart';
import 'package:treasury_department/views/main_screen.dart';
import 'package:treasury_department/views/students_view.dart';

class AppRouter {
  static final GoRouter appRouter = GoRouter(
    initialLocation: '/',
    routes: [
      // Tab Navigation Container
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          // Return your main shell containing the BottomNavigationBar / TabBar
          return MainScreen(navigationShell: navigationShell);
        },
        branches: [
          // Tab 1: Home
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, state) => BlocProvider(
                  create: (context) => StudentSearchBloc(),
                  child: const HomeView(),
                ),
              ),
            ],
          ),

          // Tab 2: Profile (Receives data)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/students',
                builder: (context, state) {
                  return const StudentsView();
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

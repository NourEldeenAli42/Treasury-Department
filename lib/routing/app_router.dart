import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:treasury_department/controllers/home_page/bloc/home_page_bloc.dart';
import 'package:treasury_department/controllers/student_page/cubit/student_search_cubit.dart';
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
          // StatefulShellBranch 1: Home
StatefulShellBranch(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        // Read any event passed through context.go('/', extra: ...)
        final eventPayload = state.extra as int?;

        return BlocProvider(
          create: (context) {
            final bloc = HomePageBloc();
            if (eventPayload != null) {
              bloc.add(SearchStudentByIdEvent(eventPayload));
            }
            return bloc;
          },
          // Note: If the BLoC is already created and you navigate back, 
          // use BlocListener or update logic below if you want dynamic triggers on rebuild:
          child: Builder(
            builder: (context) {
              if (eventPayload != null) {
                // Dispatches when navigating back to an existing tab
                context.read<HomePageBloc>().add(SearchStudentByIdEvent(eventPayload));
              }
              return const HomeView();
            },
          ),
        );
      },
    ),
  ],
),

          // Tab 2: Profile (Receives data)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/students',
                builder: (context, state) {
                  return BlocProvider(
                    create: (context) =>
                        StudentSearchCubit()..loadAllStudents(),
                    child: const StudentsView(),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}

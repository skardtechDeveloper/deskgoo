import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:ticketing_system/app/modeuls/admin/dashboard/screen/dashboard_screen.dart';
import 'package:ticketing_system/app/modeuls/auth/screen/login_screen.dart';
import 'package:ticketing_system/app/modeuls/support/screen/support_screen.dart';
import 'package:ticketing_system/app/modeuls/transaction/screen/transactions_list_screen.dart';
import 'package:ticketing_system/app/modeuls/video/screen/video_category_screen.dart';
import 'package:ticketing_system/app/modeuls/video/screen/video_list_screen.dart';

import 'app_route_names.dart';

GoRouter appRouter = GoRouter(
  // initialLocation: '/splash_screen',
  initialLocation: '/auth_screen',
  // initialLocation: FirebaseAuth.instance.currentUser != null ? '/login' : '/user_dashboard',
  routes: <RouteBase>[
    // GoRoute(
    //   path: '/splash_screen',
    //   name: AppRouteName.loginRouteName,
    //   pageBuilder: (context, state) {
    //     return CustomTransitionPage(
    //       key: state.pageKey,
    //       // transitionDuration: const Duration(milliseconds: 1000),
    //       fullscreenDialog: true,
    //       child: LoginScreen(),
    //       transitionsBuilder: (context, animation, secondaryAnimation, child) {
    //         return FadeTransition(
    //           opacity: CurveTween(
    //             curve: Curves.easeInOutCirc,
    //           ).animate(animation),
    //           child: child,
    //         );
    //       },
    //     );
    //   },
    // ),

    /////////////////// General Routes ///////////////////

    GoRoute(
      path: '/auth_screen',
      name: AppRouteName.loginRouteName,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          // transitionDuration: const Duration(milliseconds: 1000),
          fullscreenDialog: true,
          child: LoginScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(
                curve: Curves.easeInOutCirc,
              ).animate(animation),
              child: child,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/support_screen',
      name: AppRouteName.supportRouteName,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          // transitionDuration: const Duration(milliseconds: 1000),
          fullscreenDialog: true,
          child: SupportScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(
                curve: Curves.easeInOutCirc,
              ).animate(animation),
              child: child,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/video_category_screen',
      name: AppRouteName.videoCategoryRouteName,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          // transitionDuration: const Duration(milliseconds: 1000),
          fullscreenDialog: true,
          child: VideoCategoryScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(
                curve: Curves.easeInOutCirc,
              ).animate(animation),
              child: child,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/video_list_screen',
      name: AppRouteName.videoListRouteName,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          // transitionDuration: const Duration(milliseconds: 1000),
          fullscreenDialog: true,
          child: VideoListScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(
                curve: Curves.easeInOutCirc,
              ).animate(animation),
              child: child,
            );
          },
        );
      },
    ),
    GoRoute(
      path: '/transaction_list_screen',
      name: AppRouteName.transactionListRouteName,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          // transitionDuration: const Duration(milliseconds: 1000),
          fullscreenDialog: true,
          child: TransactionsListScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(
                curve: Curves.easeInOutCirc,
              ).animate(animation),
              child: child,
            );
          },
        );
      },
    ),

    /////////////////// Admin Routes ///////////////////

    GoRoute(
      path: '/admin_dashboard_screen',
      name: AppRouteName.adminDashboardRouteName,
      pageBuilder: (context, state) {
        return CustomTransitionPage(
          key: state.pageKey,
          // transitionDuration: const Duration(milliseconds: 1000),
          fullscreenDialog: true,
          child: AdminDashboardScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: CurveTween(
                curve: Curves.easeInOutCirc,
              ).animate(animation),
              child: child,
            );
          },
        );
      },
    ),
  ],
);
import 'dart:ui';

import 'package:apps/core/resources/app_router.dart';
import 'package:apps/core/resources/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// A stateful widget that represents the main page of the application,
/// containing a [BottomNavigationBar] and handling back navigation logic.
class MainPage extends StatefulWidget {
  /// Creates a [MainPage] widget.
  ///
  /// The [child] parameter is required and represents the content
  /// to be displayed in the body of the page.
  const MainPage({
    Key? key,
    required this.child,
  }) : super(key: key);

  /// The content to be displayed in the body of the page.
  final Widget child;

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: WillPopScope(
        // Intercepts the back navigation to provide custom behavior.
        onWillPop: () async {
          final String location = GoRouterState.of(context).location;

          // Allow default behavior if on an authentication-related path.
          if (location.startsWith(authPaths)) {
            return true;
          }

          // Navigate to the movies page if not currently on it.
          if (!location.startsWith(homeappsPaths)) {
            _onItemTapped(0, context);
          }
          return true;
        },
        child: widget.child,
      ),
      bottomNavigationBar: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 10,
            sigmaY: 10,
          ),
          child: Container(
            height: 80,
            child: BottomNavigationBar(
              selectedItemColor: const Color.fromARGB(255, 0, 0, 0),
              unselectedItemColor: const Color.fromARGB(255, 0, 0, 0),
              type: BottomNavigationBarType.fixed,
              items: const [
                BottomNavigationBarItem(
                  label: "SCAN",
                  icon: Icon(Icons.qr_code_scanner),
                ),
                BottomNavigationBarItem(
                  label: "HOME",
                  icon: Icon(Icons.home),
                ),
                BottomNavigationBarItem(
                  label: "TRANSACTION",
                  icon: Icon(Icons.history),
                ),
                BottomNavigationBarItem(
                  label: "PROFILE",
                  icon: Icon(Icons.person),
                ),
              ],
              currentIndex: _getSelectedIndex(context),
              onTap: (i) => _onItemTapped(i, context),
            ),
          ),
        ),
      ),
    );
  }

  /// Determines the selected index of the [BottomNavigationBar] based on the current route.
  ///
  /// Returns 0 for the movies path, 1 for TV shows, 2 for search, and 3 for the watchlist.
  int _getSelectedIndex(BuildContext context) {
    final String location = GoRouterState.of(context).location;
    if (location.startsWith(homeappsPaths)) {
      return 0;
    }
    // if (location.startsWith(tvShowsPath)) {
    //   return 1;
    // }
    // if (location.startsWith(searchPath)) {
    //   return 2;
    // }
    // if (location.startsWith(watchlistPath)) {
    //   return 3;
    // }
    return 0;
  }

  /// Handles navigation when a [BottomNavigationBar] item is tapped.
  ///
  /// Navigates to the appropriate route based on the [index] parameter.
  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0:
        context.goNamed(AppRoutes.homeRoute);
        break;
      // case 1:
      //   context.goNamed(AppRoutes.tvShowsRoute);
      //   break;
      // case 2:
      //   context.goNamed(AppRoutes.searchRoute);
      //   break;
      // case 3:
      //   context.goNamed(AppRoutes.watchlistRoute);
      //   break;
    }
  }
}

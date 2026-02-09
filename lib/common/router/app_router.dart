import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:adiyogi/common/router/app_route_path.dart';
import 'package:adiyogi/common/widgets/app_bottom_nav_bar.dart';
import 'package:adiyogi/home/routes/home_routes.dart';
import 'package:adiyogi/wallpapers/routes/wallpaper_routes.dart';
import 'package:adiyogi/songs/routes/songs_routes.dart';

// Global navigator key for OverlayService
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: appNavigatorKey,
  initialLocation: AppRoutePath.home.path,
  routes: [
    // ── Tab routes WITH bottom nav bar ────────────────────────────
    ShellRoute(
      builder: (context, state, child) {
        return ScaffoldWithNavBar(
          currentPath: state.matchedLocation,
          child: child,
        );
      },
      routes: [
        ...homeRoutes,
        ...wallpaperRoutes,
        ...songsRoutes,
      ],
    ),

    // ── Full-screen routes WITHOUT bottom nav bar ─────────────────
    // Add routes here that should NOT show the bottom nav.
    // e.g. ...onboardingRoutes,
    // e.g. ...meditationRoutes,
  ],
);

/// Scaffold wrapper that shows the [AppBottomNavBar] beneath the
/// current route's content.
class ScaffoldWithNavBar extends StatelessWidget {
  const ScaffoldWithNavBar({
    required this.currentPath,
    required this.child,
    super.key,
  });

  final String currentPath;
  final Widget child;

  int get _currentIndex {
    if (currentPath.startsWith(AppRoutePath.wallpaper.path)) return 1;
    if (currentPath.startsWith(AppRoutePath.songs.path)) return 2;
    return 0; // home
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Transparent so the child screen's own background colour
      // shows through the nav bar's gradient.
      backgroundColor: Colors.transparent,
      // Let the body extend behind the bottom nav bar area so the
      // nav bar's top-transparent gradient blends with the screen.
      extendBody: true,
      body: child,
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go(AppRoutePath.home.path);
            case 1:
              context.go(AppRoutePath.wallpaper.path);
            case 2:
              context.go(AppRoutePath.songs.path);
          }
        },
      ),
    );
  }
}

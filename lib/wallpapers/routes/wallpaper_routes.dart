import 'package:go_router/go_router.dart';

import 'package:adiyogi/common/router/app_route_path.dart';
import 'package:adiyogi/wallpapers/screens/wallpaper_screen.dart';

final wallpaperRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutePath.wallpaper.path,
    name: AppRoutePath.wallpaper.name,
    builder: (context, state) => const WallpaperScreen(),
  ),
];

import 'package:go_router/go_router.dart';

import 'package:adiyogi/common/router/app_route_path.dart';
import 'package:adiyogi/songs/screens/profile_screen.dart';

final songsRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutePath.songs.path,
    name: AppRoutePath.songs.name,
    builder: (context, state) => const SongsScreen(),
  ),
];

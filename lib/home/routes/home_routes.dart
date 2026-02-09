import 'package:go_router/go_router.dart';

import 'package:adiyogi/common/router/app_route_path.dart';
import 'package:adiyogi/home/screens/home_screen.dart';

final homeRoutes = <RouteBase>[
  GoRoute(
    path: AppRoutePath.home.path,
    name: AppRoutePath.home.name,
    builder: (context, state) => const HomeScreen(),
  ),
];

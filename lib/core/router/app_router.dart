import 'package:app_architecture/core/constants/routes_constants.dart';
import 'package:app_architecture/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';

var router = GoRouter(
  initialLocation: AppRoutes.initial,
  routes: [
    GoRoute(path: AppRoutes.initial, builder: (context, state) => HomePage()),
  ],
);

import 'package:go_router/go_router.dart';
import 'package:propnex_assignment/presentation/screens/dashboard_screen.dart';
import 'package:propnex_assignment/presentation/screens/detail_product_screen.dart';
import 'package:propnex_assignment/presentation/screens/post_product_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/dashboard',
    routes: [
      GoRoute(
        path: '/dashboard',
        name: 'dashboard',
        builder: (_, __) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/detail_product/:id',
        name: 'detail_product',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return DetailProductScreen(productId: id);
        },
      ),
      GoRoute(
        path: '/post_product/:id',
        name: 'post_product',
        builder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return PostProductScreen(productId: id);
        },
      ),
    ],
  );
}

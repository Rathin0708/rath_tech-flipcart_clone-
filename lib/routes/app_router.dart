import 'package:go_router/go_router.dart';
import '../views/main_layout.dart';
import '../views/user/splash_screen.dart';
import '../views/user/onboarding_screen.dart';
import '../views/user/login_screen.dart';
import '../views/user/otp_screen.dart';
import '../views/user/product_listing_screen.dart';
import '../views/user/product_detail_screen.dart';
import '../views/user/cart_screen.dart';
import '../views/user/checkout_screen.dart';
import '../views/user/order_success_screen.dart';
import '../views/admin/admin_dashboard.dart';
import '../views/admin/product_management.dart';
import '../views/admin/order_management.dart';
import '../views/admin/user_management.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OtpScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => const MainLayout(),
      ),
      GoRoute(
        path: '/product-listing/:category',
        builder: (context, state) => ProductListingScreen(category: state.pathParameters['category']!),
      ),
      GoRoute(
        path: '/product-details/:id',
        builder: (context, state) => ProductDetailScreen(productId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: '/checkout',
        builder: (context, state) => const CheckoutScreen(),
      ),
      GoRoute(
        path: '/order-success',
        builder: (context, state) => const OrderSuccessScreen(),
      ),
      // Admin Panel Routes
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboard(),
      ),
      GoRoute(
        path: '/admin/products',
        builder: (context, state) => const ProductManagementScreen(),
      ),
      GoRoute(
        path: '/admin/orders',
        builder: (context, state) => const OrderManagementScreen(),
      ),
      GoRoute(
        path: '/admin/users',
        builder: (context, state) => const UserManagementScreen(),
      ),
    ],
  );
}

import 'package:material_ui/material_ui.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/customer/presentation/screens/customer_home_screen.dart';
import 'route_names.dart';

/// Central route generator for the MercatoX mobile application.
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.register:
        return _buildFadeRoute(const RegisterScreen(), settings);
      case RouteNames.customerHome:
        final emailArg = settings.arguments is String
            ? settings.arguments as String
            : 'customer@gmail.com';
        return _buildFadeRoute(
          CustomerHomeScreen(customerEmail: emailArg),
          settings,
        );
      case RouteNames.login:
      default:
        return _buildFadeRoute(const LoginScreen(), settings);
    }
  }

  static PageRouteBuilder<dynamic> _buildFadeRoute(
    Widget child,
    RouteSettings settings,
  ) {
    return PageRouteBuilder<dynamic>(
      settings: settings,
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (context, animation, secondaryAnimation) => child,
      transitionsBuilder: (context, animation, secondaryAnimation, page) {
        return FadeTransition(opacity: animation, child: page);
      },
    );
  }
}

import 'package:flutter/material.dart';

import '../../Features/App Root/root_view.dart';
import '../../Features/Auth/View/SignIn/sign_in_view.dart';
import '../../Features/Auth/View/SignUp/sign_up_view.dart';
import '../../Features/Cart/View/cart_view.dart';
import '../../Features/CheckOut/View/check_out_view.dart';
import '../../Features/Home/View/home_view.dart';
import '../../Features/Product Details/View/product_details_view.dart';
import '../../Features/Profile/View/Edit Profile/edit_profile_view.dart';
import '../../Features/Profile/View/Favorites/favorites_view.dart';
import '../../Features/Profile/View/Profile Home/Widgets/profile_view_body.dart';
import '../../Features/Splash/View/splash_view.dart';

class AppRouter {
  static const String splash = '/';
  static const String signInView = '/signIn';
  static const String signUpView = '/signUp';
  static const String homeView = '/home';
  static const String cartView = '/cart';
  static const String profileView = '/profile';
  static const String productDetailsView = '/productDetails';
  static const String checkOutView = '/checkOut';
  static const String favoritesView = '/favorites';
  static const String settingsView = '/settings';
  static const String editProfileView = '/editProfile';
  static const String orderHistoryView = '/orderHistory';
  static const String changePasswordView = '/changePassword';
  static const String helpAndSupportView = '/helpAndSupport';
  static const String signOutView = '/signOut';
  static const String rootView = '/root';

  Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashView());

      case signInView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const SignInView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case signUpView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const SignUpView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case homeView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const HomeView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case cartView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const CartView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case profileView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const ProfileView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case productDetailsView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const ProductDetailsView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case checkOutView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const CheckOutView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case rootView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const RootView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case favoritesView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const FavoritesView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      case editProfileView:
        return PageRouteBuilder(
          transitionDuration: const Duration(milliseconds: 600),
          pageBuilder: (_, __, ___) => const EditProfileView(),
          transitionsBuilder: (_, animation, __, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        );
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route Not Found'))),
        );
    }
  }
}

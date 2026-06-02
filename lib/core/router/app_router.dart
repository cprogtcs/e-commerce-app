import 'package:ecommerce_app/core/router/routs.dart';
import 'package:ecommerce_app/features/forget_password/presentation/pages/forgot_password_page.dart';
import 'package:ecommerce_app/features/home/presentation/pages/home_page.dart';
import 'package:ecommerce_app/features/login/presentation/pages/login_page.dart';
import 'package:ecommerce_app/features/new_password/presentation/pages/new_password_page.dart';
import 'package:ecommerce_app/features/sign_up/presentation/pages/sign_up_page.dart';
import 'package:ecommerce_app/features/verification_code/presentation/pages/verification_code_page.dart';
import 'package:go_router/go_router.dart';

import '../../features/reviews/presentation/pages/reviews_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        // path: '/signup',
        name: Routs.signup,
        builder: (context, state) => const SignUpPage(),
      ),
      GoRoute(
        path: '/login',
        name: Routs.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/Forgotpassword',
        name: Routs.Forgotpassword,
        builder: (context, state) => const ForgotPasswordPage(),
      ),
      GoRoute(
        path: '/verification_code',
        name: Routs.verification_code,
        builder: (context, state) => const VerificationCodePage(),
      ),
      GoRoute(
        path: '/new_password',
        name: Routs.new_password,
        builder: (context, state) => const NewPasswordPage(),
      ),
      GoRoute(
        // path: '/',
        path: '/home',
        name: Routs.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/reviews',
        name: Routs.reviews,
        builder: (context, state) => const ReviewsPage(),
      ),
    ],
  );
}

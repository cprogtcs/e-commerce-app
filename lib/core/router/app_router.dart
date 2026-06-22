import 'package:ecommerce_app/core/di/dependency_injection.dart';
import 'package:ecommerce_app/core/router/routs.dart';
import 'package:ecommerce_app/features/add_review/presentation/blocs/add_review_bloc.dart';
import 'package:ecommerce_app/features/add_review/presentation/pages/add_review_page.dart';
import 'package:ecommerce_app/features/cart/presentation/pages/cart_page.dart';
import 'package:ecommerce_app/features/forget_password/presentation/blocs/forget_password_bloc.dart';
import 'package:ecommerce_app/features/forget_password/presentation/pages/forgot_password_page.dart';
import 'package:ecommerce_app/features/home/presentation/pages/home_page.dart';
import 'package:ecommerce_app/features/login/presentation/pages/login_page.dart';
import 'package:ecommerce_app/features/new_password/presentation/blocs/new_password_bloc.dart';
import 'package:ecommerce_app/features/new_password/presentation/pages/new_password_page.dart';
import 'package:ecommerce_app/features/reviews/presentation/blocs/reviews_bloc.dart';
import 'package:ecommerce_app/features/reviews/presentation/pages/reviews_page.dart';
import 'package:ecommerce_app/features/sign_up/presentation/pages/sign_up_page.dart';
import 'package:ecommerce_app/features/splash/presentation/pages/splash_page.dart';
import 'package:ecommerce_app/features/verification_code/presentation/pages/verification_code_page.dart';
import 'package:ecommerce_app/features/payment/presentation/pages/payment_page.dart';
import 'package:ecommerce_app/features/new_card/presentation/pages/new_card_page.dart';
import 'package:ecommerce_app/features/order_confirmed/presentation/pages/order_confirmed_page.dart';
import 'package:ecommerce_app/features/product_details/presentation/pages/product_details_page.dart';
import 'package:ecommerce_app/features/profile/presentation/pages/profile_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/address/presentation/pages/address_page.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        name: Routs.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/signup',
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
        builder: (context, state) => BlocProvider<ForgetPasswordBloc>(
          create: (_) => ForgetPasswordBloc(),
          child: const ForgotPasswordPage(),
        ),
      ),
      GoRoute(
        path: '/verification_code',
        name: Routs.verification_code,
        builder: (context, state) => const VerificationCodePage(),
      ),
      GoRoute(
        path: '/new_password',
        name: Routs.new_password,
        builder: (context, state) => BlocProvider<NewPasswordBloc>(
          create: (_) => NewPasswordBloc(),
          child: const NewPasswordPage(),
        ),
      ),
      GoRoute(
        path: '/home',
        name: Routs.home,
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/reviews',
        name: Routs.reviews,
        builder: (context, state) => BlocProvider<ReviewsBloc>(
          create: (_) => getIt<ReviewsBloc>(),
          child: const ReviewsPage(),
        ),
      ),
      GoRoute(
        path: '/add_review',
        name: Routs.addReview,
        builder: (context, state) => BlocProvider<AddReviewBloc>(
          create: (_) => getIt<AddReviewBloc>(),
          child: const AddReviewPage(),
        ),
      ),
      GoRoute(
        path: '/cart',
        name: Routs.cart,
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/address',
        name: Routs.address,
        builder: (context, state) => const AddressPage(),
      ),
      GoRoute(
        path: '/payment',
        name: Routs.payment,
        builder: (context, state) => const PaymentPage(),
      ),
      GoRoute(
        path: '/new_card',
        name: Routs.newCard,
        builder: (context, state) => const NewCardPage(),
      ),
      GoRoute(
        path: '/order_confirmed',
        name: Routs.orderConfirmed,
        builder: (context, state) => const OrderConfirmedPage(),
      ),
      GoRoute(
        path: '/profile',
        name: Routs.profile,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/product_details',
        name: Routs.productDetails,
        builder: (context, state) => const ProductDetailsPage(),
      ),
    ],
  );
}

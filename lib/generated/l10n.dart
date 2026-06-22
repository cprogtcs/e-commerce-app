// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Sign Up`
  String get Sign_up {
    return Intl.message('Sign Up', name: 'Sign_up', desc: '', args: []);
  }

  /// `Username`
  String get Username {
    return Intl.message('Username', name: 'Username', desc: '', args: []);
  }

  /// `Password`
  String get password {
    return Intl.message('Password', name: 'password', desc: '', args: []);
  }

  /// `Email Address`
  String get Email_address {
    return Intl.message(
      'Email Address',
      name: 'Email_address',
      desc: '',
      args: [],
    );
  }

  /// `Welcome`
  String get Welcome {
    return Intl.message('Welcome', name: 'Welcome', desc: '', args: []);
  }

  /// `Remember me`
  String get remember_me {
    return Intl.message('Remember me', name: 'remember_me', desc: '', args: []);
  }

  /// `Please enter your data to continue`
  String get description {
    return Intl.message(
      'Please enter your data to continue',
      name: 'description',
      desc: '',
      args: [],
    );
  }

  /// `Forgot Password?`
  String get Forgot_Password {
    return Intl.message(
      'Forgot Password?',
      name: 'Forgot_Password',
      desc: '',
      args: [],
    );
  }

  /// `login`
  String get login {
    return Intl.message('login', name: 'login', desc: '', args: []);
  }

  /// `Enter password`
  String get enter_password {
    return Intl.message(
      'Enter password',
      name: 'enter_password',
      desc: '',
      args: [],
    );
  }

  /// `Please write your new password`
  String get please_write_new_password {
    return Intl.message(
      'Please write your new password',
      name: 'please_write_new_password',
      desc: '',
      args: [],
    );
  }

  /// `Something went wrong`
  String get error {
    return Intl.message(
      'Something went wrong',
      name: 'error',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Email`
  String get confirm_mail {
    return Intl.message(
      'Confirm Email',
      name: 'confirm_mail',
      desc: '',
      args: [],
    );
  }

  /// `Please write your email`
  String get please_write_your_email {
    return Intl.message(
      'Please write your email',
      name: 'please_write_your_email',
      desc: '',
      args: [],
    );
  }

  /// `Verification Code`
  String get verification_code {
    return Intl.message(
      'Verification Code',
      name: 'verification_code',
      desc: '',
      args: [],
    );
  }

  /// `resend confirmation code`
  String get resend_confirmation_code {
    return Intl.message(
      'resend confirmation code',
      name: 'resend_confirmation_code',
      desc: '',
      args: [],
    );
  }

  /// `New Password`
  String get new_Password {
    return Intl.message(
      'New Password',
      name: 'new_Password',
      desc: '',
      args: [],
    );
  }

  /// `Confirm Password`
  String get confirm_Password {
    return Intl.message(
      'Confirm Password',
      name: 'confirm_Password',
      desc: '',
      args: [],
    );
  }

  /// `Reset Password`
  String get reset_Password {
    return Intl.message(
      'Reset Password',
      name: 'reset_Password',
      desc: '',
      args: [],
    );
  }

  /// `Add Review`
  String get add_review {
    return Intl.message('Add Review', name: 'add_review', desc: '', args: []);
  }

  /// `Name`
  String get name {
    return Intl.message('Name', name: 'name', desc: '', args: []);
  }

  /// `Type your name`
  String get type_your_name {
    return Intl.message(
      'Type your name',
      name: 'type_your_name',
      desc: '',
      args: [],
    );
  }

  /// `How was your experience ?`
  String get how_was_your_experience {
    return Intl.message(
      'How was your experience ?',
      name: 'how_was_your_experience',
      desc: '',
      args: [],
    );
  }

  /// `Describe your experience?`
  String get describe_your_experience {
    return Intl.message(
      'Describe your experience?',
      name: 'describe_your_experience',
      desc: '',
      args: [],
    );
  }

  /// `Star`
  String get star {
    return Intl.message('Star', name: 'star', desc: '', args: []);
  }

  /// `Submit Review`
  String get submit_review {
    return Intl.message(
      'Submit Review',
      name: 'submit_review',
      desc: '',
      args: [],
    );
  }

  /// `Reviews`
  String get reviews {
    return Intl.message('Reviews', name: 'reviews', desc: '', args: []);
  }

  /// `Enter username`
  String get enter_username {
    return Intl.message(
      'Enter username',
      name: 'enter_username',
      desc: '',
      args: [],
    );
  }

  /// `Please enter your data to continue`
  String get please_enter_data {
    return Intl.message(
      'Please enter your data to continue',
      name: 'please_enter_data',
      desc: '',
      args: [],
    );
  }

  /// `Password strength`
  String get password_strength {
    return Intl.message(
      'Password strength',
      name: 'password_strength',
      desc: '',
      args: [],
    );
  }

  /// `weak`
  String get weak {
    return Intl.message('weak', name: 'weak', desc: '', args: []);
  }

  /// `normal`
  String get normal {
    return Intl.message('normal', name: 'normal', desc: '', args: []);
  }

  /// `strong`
  String get strong {
    return Intl.message('strong', name: 'strong', desc: '', args: []);
  }

  /// `Already have an account?`
  String get already_have_account {
    return Intl.message(
      'Already have an account?',
      name: 'already_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Enter email`
  String get enter_email {
    return Intl.message('Enter email', name: 'enter_email', desc: '', args: []);
  }

  /// `Confirm Code`
  String get confirm_code {
    return Intl.message(
      'Confirm Code',
      name: 'confirm_code',
      desc: '',
      args: [],
    );
  }

  /// `resend confirmation code`
  String get resend_code {
    return Intl.message(
      'resend confirmation code',
      name: 'resend_code',
      desc: '',
      args: [],
    );
  }

  /// `Verification`
  String get verification {
    return Intl.message(
      'Verification',
      name: 'verification',
      desc: '',
      args: [],
    );
  }

  /// `Hello`
  String get hello {
    return Intl.message('Hello', name: 'hello', desc: '', args: []);
  }

  /// `Welcome to Laza.`
  String get welcome_to_laza {
    return Intl.message(
      'Welcome to Laza.',
      name: 'welcome_to_laza',
      desc: '',
      args: [],
    );
  }

  /// `Choose Brand`
  String get choose_brand {
    return Intl.message(
      'Choose Brand',
      name: 'choose_brand',
      desc: '',
      args: [],
    );
  }

  /// `View All`
  String get view_all {
    return Intl.message('View All', name: 'view_all', desc: '', args: []);
  }

  /// `New Arrival`
  String get new_arrival {
    return Intl.message('New Arrival', name: 'new_arrival', desc: '', args: []);
  }

  /// `Search...`
  String get search {
    return Intl.message('Search...', name: 'search', desc: '', args: []);
  }

  /// `Shirt`
  String get shirt {
    return Intl.message('Shirt', name: 'shirt', desc: '', args: []);
  }

  /// `T-Shirt`
  String get tshirt {
    return Intl.message('T-Shirt', name: 'tshirt', desc: '', args: []);
  }

  /// `Jacket`
  String get jacket {
    return Intl.message('Jacket', name: 'jacket', desc: '', args: []);
  }

  /// `Blue`
  String get blue {
    return Intl.message('Blue', name: 'blue', desc: '', args: []);
  }

  /// `Details`
  String get details {
    return Intl.message('Details', name: 'details', desc: '', args: []);
  }

  /// `Size`
  String get size {
    return Intl.message('Size', name: 'size', desc: '', args: []);
  }

  /// `Description`
  String get description_label {
    return Intl.message(
      'Description',
      name: 'description_label',
      desc: '',
      args: [],
    );
  }

  /// `Add to Cart`
  String get add_to_cart {
    return Intl.message('Add to Cart', name: 'add_to_cart', desc: '', args: []);
  }

  /// `Total Price`
  String get total_price {
    return Intl.message('Total Price', name: 'total_price', desc: '', args: []);
  }

  /// `Cart`
  String get cart {
    return Intl.message('Cart', name: 'cart', desc: '', args: []);
  }

  /// `Delivery Address`
  String get delivery_address {
    return Intl.message(
      'Delivery Address',
      name: 'delivery_address',
      desc: '',
      args: [],
    );
  }

  /// `Payment Method`
  String get payment_method {
    return Intl.message(
      'Payment Method',
      name: 'payment_method',
      desc: '',
      args: [],
    );
  }

  /// `Order Info`
  String get order_info {
    return Intl.message('Order Info', name: 'order_info', desc: '', args: []);
  }

  /// `Subtotal`
  String get subtotal {
    return Intl.message('Subtotal', name: 'subtotal', desc: '', args: []);
  }

  /// `Shipping cost`
  String get shipping_cost {
    return Intl.message(
      'Shipping cost',
      name: 'shipping_cost',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get total {
    return Intl.message('Total', name: 'total', desc: '', args: []);
  }

  /// `Checkout`
  String get checkout {
    return Intl.message('Checkout', name: 'checkout', desc: '', args: []);
  }

  /// `Payment`
  String get payment {
    return Intl.message('Payment', name: 'payment', desc: '', args: []);
  }

  /// `Card Owner`
  String get card_owner {
    return Intl.message('Card Owner', name: 'card_owner', desc: '', args: []);
  }

  /// `Card Number`
  String get card_number {
    return Intl.message('Card Number', name: 'card_number', desc: '', args: []);
  }

  /// `EXP`
  String get exp {
    return Intl.message('EXP', name: 'exp', desc: '', args: []);
  }

  /// `CVV`
  String get cvv {
    return Intl.message('CVV', name: 'cvv', desc: '', args: []);
  }

  /// `Save card info`
  String get save_card_info {
    return Intl.message(
      'Save card info',
      name: 'save_card_info',
      desc: '',
      args: [],
    );
  }

  /// `Save Card`
  String get save_card {
    return Intl.message('Save Card', name: 'save_card', desc: '', args: []);
  }

  /// `Add New Card`
  String get add_new_card {
    return Intl.message(
      'Add New Card',
      name: 'add_new_card',
      desc: '',
      args: [],
    );
  }

  /// `Country`
  String get country {
    return Intl.message('Country', name: 'country', desc: '', args: []);
  }

  /// `City`
  String get city {
    return Intl.message('City', name: 'city', desc: '', args: []);
  }

  /// `Phone Number`
  String get phone_number {
    return Intl.message(
      'Phone Number',
      name: 'phone_number',
      desc: '',
      args: [],
    );
  }

  /// `Address`
  String get address {
    return Intl.message('Address', name: 'address', desc: '', args: []);
  }

  /// `Save Address`
  String get save_address {
    return Intl.message(
      'Save Address',
      name: 'save_address',
      desc: '',
      args: [],
    );
  }

  /// `Enter your name`
  String get enter_name {
    return Intl.message(
      'Enter your name',
      name: 'enter_name',
      desc: '',
      args: [],
    );
  }

  /// `Enter your country`
  String get enter_country {
    return Intl.message(
      'Enter your country',
      name: 'enter_country',
      desc: '',
      args: [],
    );
  }

  /// `Enter your city`
  String get enter_city {
    return Intl.message(
      'Enter your city',
      name: 'enter_city',
      desc: '',
      args: [],
    );
  }

  /// `Enter your phone number`
  String get enter_phone {
    return Intl.message(
      'Enter your phone number',
      name: 'enter_phone',
      desc: '',
      args: [],
    );
  }

  /// `Enter your address`
  String get enter_address {
    return Intl.message(
      'Enter your address',
      name: 'enter_address',
      desc: '',
      args: [],
    );
  }

  /// `Save as primary address`
  String get save_primary_address {
    return Intl.message(
      'Save as primary address',
      name: 'save_primary_address',
      desc: '',
      args: [],
    );
  }

  /// `Add Card`
  String get add_card {
    return Intl.message('Add Card', name: 'add_card', desc: '', args: []);
  }

  /// `Order Confirmed!`
  String get order_confirmed_title {
    return Intl.message(
      'Order Confirmed!',
      name: 'order_confirmed_title',
      desc: '',
      args: [],
    );
  }

  /// `Your order has been confirmed, we will send you confirmation email shortly.`
  String get order_confirmed_message {
    return Intl.message(
      'Your order has been confirmed, we will send you confirmation email shortly.',
      name: 'order_confirmed_message',
      desc: '',
      args: [],
    );
  }

  /// `Go to Orders`
  String get go_to_orders {
    return Intl.message(
      'Go to Orders',
      name: 'go_to_orders',
      desc: '',
      args: [],
    );
  }

  /// `Continue Shopping`
  String get continue_shopping {
    return Intl.message(
      'Continue Shopping',
      name: 'continue_shopping',
      desc: '',
      args: [],
    );
  }

  /// `Profile`
  String get profile {
    return Intl.message('Profile', name: 'profile', desc: '', args: []);
  }

  /// `Verified Profile`
  String get verified_profile {
    return Intl.message(
      'Verified Profile',
      name: 'verified_profile',
      desc: '',
      args: [],
    );
  }

  /// `Orders`
  String get orders {
    return Intl.message('Orders', name: 'orders', desc: '', args: []);
  }

  /// `Dark Mode`
  String get dark_mode {
    return Intl.message('Dark Mode', name: 'dark_mode', desc: '', args: []);
  }

  /// `Account Information`
  String get account_information {
    return Intl.message(
      'Account Information',
      name: 'account_information',
      desc: '',
      args: [],
    );
  }

  /// `Order`
  String get order {
    return Intl.message('Order', name: 'order', desc: '', args: []);
  }

  /// `My Cards`
  String get my_cards {
    return Intl.message('My Cards', name: 'my_cards', desc: '', args: []);
  }

  /// `Wishlist`
  String get wishlist {
    return Intl.message('Wishlist', name: 'wishlist', desc: '', args: []);
  }

  /// `Settings`
  String get settings {
    return Intl.message('Settings', name: 'settings', desc: '', args: []);
  }

  /// `Logout`
  String get logout {
    return Intl.message('Logout', name: 'logout', desc: '', args: []);
  }

  /// `Good morning`
  String get good_morning {
    return Intl.message(
      'Good morning',
      name: 'good_morning',
      desc: '',
      args: [],
    );
  }

  /// `or continue with`
  String get or_continue_with {
    return Intl.message(
      'or continue with',
      name: 'or_continue_with',
      desc: '',
      args: [],
    );
  }

  /// `or sign up with`
  String get or_sign_up_with {
    return Intl.message(
      'or sign up with',
      name: 'or_sign_up_with',
      desc: '',
      args: [],
    );
  }

  /// `Get 25% Off`
  String get get_25_off {
    return Intl.message('Get 25% Off', name: 'get_25_off', desc: '', args: []);
  }

  /// `On your first order today`
  String get first_order_promo {
    return Intl.message(
      'On your first order today',
      name: 'first_order_promo',
      desc: '',
      args: [],
    );
  }

  /// `Claim`
  String get claim {
    return Intl.message('Claim', name: 'claim', desc: '', args: []);
  }

  /// `Sign In`
  String get sign_in {
    return Intl.message('Sign In', name: 'sign_in', desc: '', args: []);
  }

  /// `Don't have an account?`
  String get dont_have_account {
    return Intl.message(
      'Don\'t have an account?',
      name: 'dont_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Sign up`
  String get sign_up_now {
    return Intl.message('Sign up', name: 'sign_up_now', desc: '', args: []);
  }

  /// `Already a member?`
  String get do_have_account {
    return Intl.message(
      'Already a member?',
      name: 'do_have_account',
      desc: '',
      args: [],
    );
  }

  /// `Log in`
  String get log_in_now {
    return Intl.message('Log in', name: 'log_in_now', desc: '', args: []);
  }

  /// `Classic Black Tee`
  String get classic_black_tee {
    return Intl.message(
      'Classic Black Tee',
      name: 'classic_black_tee',
      desc: '',
      args: [],
    );
  }

  /// `Premium 100% cotton crew neck`
  String get classic_black_tee_subtitle {
    return Intl.message(
      'Premium 100% cotton crew neck',
      name: 'classic_black_tee_subtitle',
      desc: '',
      args: [],
    );
  }

  /// `Crafted in Japan from 100% premium cotton, this relaxed-fit tee has a clean crew neck and a durable ribbed collar - an everyday essential built to last.`
  String get classic_black_tee_description {
    return Intl.message(
      'Crafted in Japan from 100% premium cotton, this relaxed-fit tee has a clean crew neck and a durable ribbed collar - an everyday essential built to last.',
      name: 'classic_black_tee_description',
      desc: '',
      args: [],
    );
  }

  /// `Size guide`
  String get size_guide {
    return Intl.message('Size guide', name: 'size_guide', desc: '', args: []);
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}

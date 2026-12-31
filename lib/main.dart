import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'viewmodels/app_viewmodel.dart';
import 'viewmodels/cart_viewmodel.dart';
import 'viewmodels/categories_viewmodel.dart';
import 'viewmodels/checkout_viewmodel.dart';
import 'viewmodels/home_viewmodel.dart';
import 'viewmodels/orders_viewmodel.dart';
import 'viewmodels/otp_verification_viewmodel.dart';
import 'viewmodels/phone_login_viewmodel.dart';
import 'viewmodels/product_details_viewmodel.dart';
import 'viewmodels/product_listing_viewmodel.dart';
import 'viewmodels/profile_viewmodel.dart';
import 'viewmodels/registration_viewmodel.dart';
import 'viewmodels/saved_addresses_viewmodel.dart';
import 'viewmodels/splash_viewmodel.dart';
import 'viewmodels/welcome_viewmodel.dart';
import 'views/auth/otp_verification_view.dart';
import 'views/auth/phone_login_view.dart';
import 'views/auth/registration_view.dart';
import 'views/auth/welcome_view.dart';
import 'views/home/home_view.dart';
import 'views/splash/splash_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  void _openPhoneLogin(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (loginContext) => PhoneLoginView(
          onOtpSent: () {
            final phone =
                loginContext.read<PhoneLoginViewModel>().fullPhoneNumber;
            Navigator.of(loginContext).push(
              MaterialPageRoute<void>(
                builder: (otpContext) => OtpVerificationView(
                  phoneNumber: phone,
                  onVerified: () {
                    Navigator.of(otpContext).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (regContext) => RegistrationView(
                          phoneNumber: phone,
                          onRegistered: () {
                            Navigator.of(regContext).pushAndRemoveUntil(
                              MaterialPageRoute<void>(
                                builder: (_) => const HomeView(),
                              ),
                              (route) => false,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppViewModel>(
          create: (_) => AppViewModel(),
        ),
        ChangeNotifierProvider<CartViewModel>(
          create: (_) => CartViewModel(),
        ),
        ChangeNotifierProvider<CheckoutViewModel>(
          create: (_) => CheckoutViewModel(),
        ),
        ChangeNotifierProvider<OrdersViewModel>(
          create: (_) => OrdersViewModel(),
        ),
        ChangeNotifierProvider<ProfileViewModel>(
          create: (_) => ProfileViewModel(),
        ),
        ChangeNotifierProvider<SavedAddressesViewModel>(
          create: (_) => SavedAddressesViewModel(),
        ),
        ChangeNotifierProvider<SplashViewModel>(
          create: (_) => SplashViewModel(),
        ),
        ChangeNotifierProvider<WelcomeViewModel>(
          create: (_) => WelcomeViewModel(),
        ),
        ChangeNotifierProvider<PhoneLoginViewModel>(
          create: (_) => PhoneLoginViewModel(),
        ),
        ChangeNotifierProvider<OtpVerificationViewModel>(
          create: (_) => OtpVerificationViewModel(),
        ),
        ChangeNotifierProvider<RegistrationViewModel>(
          create: (_) => RegistrationViewModel(),
        ),
        ChangeNotifierProvider<HomeViewModel>(
          create: (_) => HomeViewModel(),
        ),
        ChangeNotifierProvider<CategoriesViewModel>(
          create: (_) => CategoriesViewModel(),
        ),
        ChangeNotifierProvider<ProductListingViewModel>(
          create: (_) => ProductListingViewModel(),
        ),
        ChangeNotifierProvider<ProductDetailsViewModel>(
          create: (_) => ProductDetailsViewModel(),
        ),
      ],
      child: MaterialApp(
        title: 'MY HARDWARE',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: SplashView(
          nextScreenBuilder: (navContext) => WelcomeView(
            onGetStarted: () => _openPhoneLogin(navContext),
            onLogin: () => _openPhoneLogin(navContext),
          ),
        ),
      ),
    );
  }
}

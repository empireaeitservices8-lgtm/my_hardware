import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'config/app_config.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/view/otp_verification_view.dart';
import 'features/auth/view/phone_login_view.dart';
import 'features/auth/view/registration_view.dart';
import 'features/auth/view/welcome_view.dart';
import 'features/auth/view_model/otp_verification_viewmodel.dart';
import 'features/auth/view_model/phone_login_viewmodel.dart';
import 'features/auth/view_model/registration_viewmodel.dart';
import 'features/auth/view_model/welcome_viewmodel.dart';
import 'features/cart/view_model/cart_viewmodel.dart';
import 'features/cart/view_model/checkout_viewmodel.dart';
import 'features/categories/view_model/categories_viewmodel.dart';
import 'features/home/view_model/home_viewmodel.dart';
import 'features/main_shell/view/my_main_page.dart';
import 'features/main_shell/view_model/main_shell_viewmodel.dart';
import 'features/orders/view_model/orders_viewmodel.dart';
import 'features/products/view_model/product_details_viewmodel.dart';
import 'features/products/view_model/product_listing_viewmodel.dart';
import 'features/profile/view_model/profile_viewmodel.dart';
import 'features/profile/view_model/saved_addresses_viewmodel.dart';
import 'features/splash/view/splash_view.dart';
import 'features/splash/view_model/splash_viewmodel.dart';
import 'features/wishlist/view_model/wishlist_viewmodel.dart';
import 'helpers/sp_helper.dart';
import 'providers/app_viewmodel.dart';
import 'providers/language_provider.dart';
import 'providers/theme_provider.dart';
import 'services/web_api_services.dart';
import 'utils/colors.dart';
import 'utils/localization.dart';
import 'utils/routes.dart';
import 'utils/themes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations(const [
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  await SPHelper.init();
  await WebAPIService.instance.initTokenToHeader();

  try {
    await Firebase.initializeApp();
  } catch (e) {
    if (kDebugMode) {
      debugPrint('[Firebase] Initialization skipped or failed: $e');
    }
  }

  final savedThemeMode = await AdaptiveTheme.getThemeMode();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>(
          create: (_) => ThemeProvider()..loadThemeMode(),
        ),
        ChangeNotifierProvider<LanguageProvider>(
          create: (_) => LanguageProvider()..loadSavedLocale(),
        ),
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
        ChangeNotifierProvider<WishlistViewModel>(
          create: (_) => WishlistViewModel(),
        ),
        ChangeNotifierProvider<MainShellViewModel>(
          create: (_) => MainShellViewModel(),
        ),
      ],
      child: MyApp(savedThemeMode: savedThemeMode),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    this.savedThemeMode,
  });

  final AdaptiveThemeMode? savedThemeMode;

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
                            regContext.read<MainShellViewModel>().resetToHome();
                            Navigator.of(regContext).pushAndRemoveUntil(
                              MaterialPageRoute<void>(
                                builder: (_) => const MyMainPage(),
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
    return ScreenUtilInit(
      designSize: AppConfig.designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) {
        return AdaptiveTheme(
          light: AppTheme.lightTheme,
          dark: AppThemes.darkTheme,
          initial: savedThemeMode ?? AdaptiveThemeMode.light,
          builder: (theme, darkTheme) {
            return Consumer2<ThemeProvider, LanguageProvider>(
              builder: (context, themeProvider, languageProvider, _) {
                return MaterialApp(
                  title: 'MY HARDWARE',
                  debugShowCheckedModeBanner: false,
                  navigatorKey: AppConfig.navKey,
                  theme: theme,
                  darkTheme: darkTheme,
                  themeMode: themeProvider.themeMode,
                  locale: languageProvider.locale,
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                  ],
                  routes: appRoutes(),
                  onGenerateRoute: onAppGenerateRoute,
                  home: SplashView(
                    nextScreenBuilder: (navContext) => WelcomeView(
                      onGetStarted: () => _openPhoneLogin(navContext),
                      onLogin: () => _openPhoneLogin(navContext),
                    ),
                  ),
                  builder: (context, child) {
                    return Stack(
                      children: [
                        child ?? const SizedBox.shrink(),
                        ValueListenableBuilder<int>(
                          valueListenable: WebAPIService.activeRequestCount,
                          builder: (context, activeCount, _) {
                            if (activeCount <= 0) {
                              return const SizedBox.shrink();
                            }
                            return Positioned.fill(
                              child: ColoredBox(
                                color: Colors.black.withValues(alpha: 0.24),
                                child: Center(
                                  child: Container(
                                    width: 76,
                                    height: 76,
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(18),
                                      border: Border.all(
                                        color: AppColors.border,
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black
                                              .withValues(alpha: 0.10),
                                          blurRadius: 18,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: const Center(
                                      child: SizedBox(
                                        width: 28,
                                        height: 28,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.8,
                                          valueColor:
                                              AlwaysStoppedAnimation<Color>(
                                            AppColors.primary,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

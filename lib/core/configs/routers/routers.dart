import 'package:get/get.dart';
import 'package:wink_up/core/configs/routers/routers_name.dart';
import 'package:wink_up/main.dart';
import 'package:wink_up/presentation/onboarding_view/onboarding_view.dart';
import 'package:wink_up/presentation/onboarding_view/splash_view.dart';


class AppRoutes {
  static appRoute() => [
        GetPage(
          name: RouteName.splashView,
          page: () => const SplashView(),
        ),
    GetPage(
          name: RouteName.onboardingView,
          page: () => const OnboardingView(),
        ),
    GetPage(
      name: RouteName.bottomNavigationScreen,
      page: () => const SimpleBottomNav(),
    ),
      ];
}

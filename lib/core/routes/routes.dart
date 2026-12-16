import 'package:cis_logistics_app/core/di/dependency_injection.dart';
import 'package:cis_logistics_app/core/utils/app_constants.dart';
import 'package:cis_logistics_app/features/authentication/presentation/manager/auth_cubit.dart';
import 'package:cis_logistics_app/features/authentication/presentation/view/confirmation_code_view.dart';
import 'package:cis_logistics_app/features/authentication/presentation/view/forget_password_view.dart';
import 'package:cis_logistics_app/features/authentication/presentation/view/password_change_success_screen.dart';
import 'package:cis_logistics_app/features/authentication/presentation/view/reset_password_view.dart';
import 'package:cis_logistics_app/features/authentication/presentation/view/sign_in_view.dart';
import 'package:cis_logistics_app/features/scanner/presentation/views/attendance_confirmed_view.dart';
import 'package:cis_logistics_app/features/home/presentation/view/main_page_view.dart';
import 'package:cis_logistics_app/features/scanner/presentation/views/scanning_canceled_view.dart';
import 'package:cis_logistics_app/features/onboarding/presentation/views/on_boarding_screen.dart';
import 'package:cis_logistics_app/features/profile/presentation/manager/user_cubit.dart';
import 'package:cis_logistics_app/features/profile/presentation/view/change_password_view.dart';
import 'package:cis_logistics_app/features/profile/presentation/view/user_profile_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  Route? getRoute(RouteSettings settings) {
    switch (settings.name) {
      //*OnBoarding Screen
      case Routes.onBoardingScreen:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());

      //* Authentication Routes
      case Routes.signInScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>(
            create: (context) => getIt<AuthCubit>(),
            child: const SignInView(),
          ),
        );

      case Routes.forgotPasswordScreen:
        return MaterialPageRoute(
          builder: (_) =>
              BlocProvider<AuthCubit>(
                    create: (context) => getIt<AuthCubit>(),
                    child: const ForgetPasswordView(),
                  )
                  as Widget,
        );

      case Routes.confirmationCodeScreen:
        final String email = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>(
            create: (context) => getIt<AuthCubit>(),
            child: ConfirmationCodeView(email: email),
          ),
        );

      case Routes.resetPasswordScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        final email = args?['email'] as String? ?? '';
        final otp = args?['otp'] as String? ?? '';
        return MaterialPageRoute(
          builder: (_) => BlocProvider<AuthCubit>.value(
            value: getIt<AuthCubit>(),
            child: ResetPasswordView(email: email, otp: otp),
          ),
        );

      case Routes.passwordChangeSuccessScreen:
        return MaterialPageRoute(
          builder: (_) => const PasswordChangeSuccessView(),
        );

      //* app main screens
      case Routes.mainPageScreen:
        final args = settings.arguments as Map<String, dynamic>?;
        final initialIndex = args?['initialIndex'] as int? ?? 0;
        final showLoginSuccess = args?['showLoginSuccess'] as bool? ?? false;
        return MaterialPageRoute(
          builder: (_) => BlocProvider<UserCubit>(
            create: (context) => getIt<UserCubit>()..loadUserData(),
            child: MainPageView(
              initialIndex: initialIndex,
              showLoginSuccess: showLoginSuccess,
            ),
          ),
        );

      case Routes.scanningCanceledScreen:
        return MaterialPageRoute(builder: (_) => const ScanningCanceledView());

      case Routes.attendanceConfirmedScreen:
        return MaterialPageRoute(
          builder: (_) => const AttendanceConfirmedView(),
        );

      //* User Profile
      case Routes.userProfileScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<UserCubit>.value(
            value: getIt<UserCubit>(),
            child: const UserProfileView(),
          ),
        );
      case Routes.changePasswordScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider<UserCubit>.value(
            value: getIt<UserCubit>(),
            child: const ChangePasswordView(),
          ),
        );

      default:
        return null;
    }
  }
}

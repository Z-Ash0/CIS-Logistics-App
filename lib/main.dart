import 'dart:math' as math;

import 'package:cis_logistics_app/core/di/dependency_injection.dart';
import 'package:cis_logistics_app/core/helpers/local_storage_extention.dart';
import 'package:cis_logistics_app/core/routes/routes.dart';
import 'package:cis_logistics_app/core/services/storage_service.dart';
import 'package:cis_logistics_app/core/utils/app_constants.dart';
import 'package:cis_logistics_app/features/theme/logic/theme_cubit.dart';
import 'package:cis_logistics_app/features/theme/presentation/theme_data_dark.dart';
import 'package:cis_logistics_app/features/theme/presentation/theme_data_light.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await setupDependencies();
  runApp(const CISLogistics());
}

/// Widest the app content gets; larger screens show it centered.
const double _maxContentWidth = 600;
bool? _portraitLocked;

Widget _responsiveFrame(BuildContext context, Widget child) {
  final media = MediaQuery.of(context);
  _applyOrientationPolicy(media.size);

  final width = math.min(media.size.width, _maxContentWidth);
  final isNarrowed = width < media.size.width;
  return ColoredBox(
    color: Theme.of(context).scaffoldBackgroundColor,
    child: Center(
      child: SizedBox(
        width: width,
        // Report the column as the screen so screen-based sizes fit inside it.
        child: MediaQuery(
          data: media
              .copyWith(size: Size(width, media.size.height))
              .removePadding(removeLeft: isNarrowed, removeRight: isNarrowed),
          child: child,
        ),
      ),
    ),
  );
}

// Phones stay portrait. Android 16+ ignores orientation locks when the shortest
// side is >= 600dp (tablets, unfolded foldables), so let those rotate freely.
void _applyOrientationPolicy(Size size) {
  final lockPortrait = size.shortestSide < 600;
  if (lockPortrait == _portraitLocked) return;
  _portraitLocked = lockPortrait;
  SystemChrome.setPreferredOrientations(
    lockPortrait
        ? const [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]
        : const [],
  );
}

class CISLogistics extends StatelessWidget {
  const CISLogistics({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>(
      create: (_) => getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (_, newTheme) => MaterialApp(
          title: 'CIS Logistikawy',
          debugShowCheckedModeBanner: false,
          theme: getLightTheme(),
          darkTheme: getDarkTheme(),
          themeMode: newTheme,
          onGenerateRoute: AppRoutes().getRoute,
          initialRoute: _getInitialRoute(),
          builder: (context, child) => _responsiveFrame(context, child!),
        ),
      ),
    );
  }

  String _getInitialRoute() {
    return getIt<StorageService>().isFirstTime
        ? Routes.onBoardingScreen
        : getIt<StorageService>().isLoggedIn
        ? Routes.mainPageScreen
        : Routes.signInScreen;
  }
}

import 'package:docdoc/core/di/dependancy_injection.dart';
import 'package:docdoc/core/routing/routes.dart';
import 'package:docdoc/feature/home/home_screen.dart';
import 'package:docdoc/feature/login/logic/cubit/login_cubit.dart';
import 'package:docdoc/feature/login/ui/login_screen.dart';
import 'package:docdoc/feature/onbording/onbording_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.onBordingScreen:
        return MaterialPageRoute(builder: (_) => const OnbordingScreen());
      case Routes.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case Routes.homeScreen:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text("No route defined for ${settings.name}")),
          ),
        );
    }
  }
}

import 'package:cubit_clean_code/config/routes/routes_name.dart';
import 'package:cubit_clean_code/repository/auth/login_repository.dart';
import 'package:cubit_clean_code/repository/movies/movies_repository.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'config/routes/routes.dart';
import 'cubit/counter/counter_cubit.dart';
import 'cubit/language_cubit/locale_cubit.dart';
import 'cubit/login/login_cubit.dart';
import 'cubit/movies/movies_cubit.dart';
import 'cubit/theme/theme_cubit.dart';


GetIt getIt = GetIt.instance;

void main() async {
  serviceLocator();
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ur')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => CounterCubit()),
          BlocProvider(create: (_) => ThemeCubit()),
          BlocProvider(create: (_) => LocaleCubit()),
          BlocProvider(create: (_) => LoginCubit(getIt())),
          //BlocProvider(create: (_) => MoviesCubit(moviesRepository: MoviesRepository())),

        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeMode>(
      builder: (context, themeMode) {
        return BlocBuilder<LocaleCubit, Locale>(
          builder: (context, locale) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Flutter Cubit Clean Code',
              themeMode: themeMode,
              theme: ThemeData.light(),
              darkTheme: ThemeData.dark(),
              locale: locale,
              supportedLocales: context.supportedLocales,
              localizationsDelegates: context.localizationDelegates,
              initialRoute: RoutesName.splashScreen,
              onGenerateRoute: Routes.generateRoute,
            );
          },
        );
      },
    );
  }
}

void serviceLocator() {
  getIt.registerLazySingleton<MoviesRepository>(() => MoviesRepository());
  getIt.registerLazySingleton<LoginRepository>(() => LoginRepository());
}

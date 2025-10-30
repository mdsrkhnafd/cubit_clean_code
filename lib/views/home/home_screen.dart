import 'package:cubit_clean_code/config/routes/routes_name.dart';
import 'package:cubit_clean_code/cubit/login/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/language_cubit/locale_cubit.dart';
import '../../cubit/theme/theme_cubit.dart';
import '../../data/response/enums.dart';
import '../../utils/utils.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == PostApiStatus.completed &&
            state.message?.contains("Logged out") == true) {
          Utils.flushBarSuccessMessage(state.message ?? "Logged out", context);
          Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
          context.read<LoginCubit>().resetStatus();
        } else if (state.status == PostApiStatus.error) {
          Utils.flushBarErrorMessage(state.message ?? "Error", context);
          context.read<LoginCubit>().resetStatus();
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Home Screen'),
          actions: [
            IconButton(
              onPressed: () {
                context.read<LoginCubit>().logout();
              },
              icon: Icon(Icons.logout),
            ),
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, '/profile-screen');
              },
              icon: Icon(Icons.person),
            ),
            IconButton(
              icon: const Icon(Icons.language),
              onPressed: () {
                context.read<LocaleCubit>().toggleLocale(context);
              },
            ),
            IconButton(
              icon: const Icon(Icons.dark_mode),
              onPressed: () {
                context.read<ThemeCubit>().toggleTheme();
              },
            ),
            IconButton(
              onPressed: () {
                Navigator.pushNamed(context, RoutesName.moviesScreen);
              },
              icon: Icon(Icons.movie),
            ),
          ],
        ),
        body: Center(
          child: Text("Home Screen"),
        ),
      ),
    );
  }
}


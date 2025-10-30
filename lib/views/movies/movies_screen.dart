import 'package:cubit_clean_code/cubit/movies/movies_cubit.dart';
import 'package:flutter/material.dart';
import '../../main.dart';
import 'widgets/custom_app_bar.dart';
import 'widgets/movies_body.dart';

class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  late MoviesCubit moviesCubit;

  @override
  void initState() {
    super.initState();
    moviesCubit = MoviesCubit(moviesRepository: getIt());
  }

  @override
  void dispose() {
    moviesCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Popular TV Shows'),
      body: MoviesBody(moviesCubit: moviesCubit),
    );
  }
}

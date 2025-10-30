import 'package:cubit_clean_code/data/exceptions/app_exceptions.dart';
import 'package:cubit_clean_code/data/response/api_response.dart';
import 'package:cubit_clean_code/models/movies/movies.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repository/movies/movies_repository.dart';

part 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  MoviesRepository moviesRepository;
  MoviesCubit({required this.moviesRepository})
    : super(MoviesState(moviesList: ApiResponse.loading()));

  Future<void> getMovies() async {
    emit(MoviesState(moviesList: ApiResponse.loading()));
    try {
      final movies = await moviesRepository.fetchMoviesApiService();
      emit(MoviesState(moviesList: ApiResponse.completed(movies)));
    } on AppException catch (e) {
      emit(MoviesState(moviesList: ApiResponse.error(e.message)));
    } catch (e) {
      emit(MoviesState(moviesList: ApiResponse.error(e.toString())));
    }
  }
}

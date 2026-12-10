import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:topicrevision/features/movies/domain/repositories/movie_repository.dart';
import 'package:topicrevision/features/movies/presentation/bloc/movie_event.dart';
import 'package:topicrevision/features/movies/presentation/bloc/movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final MovieRepository movieRepository;
  MovieBloc(this.movieRepository) : super(MovieInitial()) {
    on<MovieFetchRequested>((event, emit) async {
      try {
        emit(MovieLoading());
        final movies = await movieRepository.getMovies();
        emit(MovieSuccess(movies));
      } catch (e) {
        emit(MovieFailure(e.toString()));
      }
    });
  }
}

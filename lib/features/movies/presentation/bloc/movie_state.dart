import 'package:topicrevision/features/movies/domain/entities/movie.dart';

abstract class MovieState {}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class MovieSuccess extends MovieState {
  final List<Movie> movies;
  MovieSuccess(this.movies);
}

class MovieFailure extends MovieState {
  final String message;
  MovieFailure(this.message);
}

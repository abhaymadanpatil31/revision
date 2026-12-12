import 'package:equatable/equatable.dart';
import 'package:topicrevision/features/movies/domain/entities/movie.dart';

abstract class MovieState extends Equatable {
  @override
  const MovieState();
  @override
  List<Object?> get props => [];
}

class MovieInitial extends MovieState {}

class MovieLoading extends MovieState {}

class MovieSuccess extends MovieState {
  final List<Movie> movies;
  const MovieSuccess(this.movies);
  @override
  List<Object?> get props => [movies];
}

class MovieFailure extends MovieState {
  final String message;
  const MovieFailure(this.message);
  @override
  List<Object?> get props => [message];
}

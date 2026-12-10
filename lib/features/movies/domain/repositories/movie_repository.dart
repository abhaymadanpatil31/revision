import 'package:topicrevision/features/movies/domain/entities/movie.dart';

abstract class MovieRepository {
  Future<List<Movie>> getMovies ();
}

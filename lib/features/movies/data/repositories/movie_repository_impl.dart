import 'package:topicrevision/features/movies/data/datasources/movie_remote_data_source.dart';
import 'package:topicrevision/features/movies/domain/entities/movie.dart';
import 'package:topicrevision/features/movies/domain/repositories/movie_repository.dart';

class MovieRepositoryImpl implements MovieRepository {
  MovieRemoteDataSource movieRemoteDataSource;
  MovieRepositoryImpl(this.movieRemoteDataSource);
  @override
  Future<List<Movie>> getMovies() async {
    return movieRemoteDataSource.fetchMovies();
  }
}

import 'package:dio/dio.dart';
import 'package:topicrevision/features/movies/data/models/movie_model.dart';

class MovieRemoteDataSource {
  final Dio dio;
  MovieRemoteDataSource(this.dio);
  Future<List<MovieModel>> fetchMovies() async {
    final response = await dio.get(
      'https://api.tvmaze.com/search/shows?q=batman',
    );
    final List<dynamic> data = response.data;
    return data.map((item) {
      final show = item['show'] as Map<String, dynamic>;
      return MovieModel.fromJson(show);
    }).toList();
  }
}

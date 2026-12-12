import '../../domain/entities/movie.dart';

class MovieModel extends Movie {
  const MovieModel({required super.id, required super.title});
  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(id: json["id"], title: json["title"]);
  }
}

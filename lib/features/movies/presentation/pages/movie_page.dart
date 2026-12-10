import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:topicrevision/features/movies/data/repositories/movie_repository_impl.dart';
import 'package:topicrevision/features/movies/presentation/bloc/movie_bloc.dart';
import 'package:topicrevision/features/movies/presentation/bloc/movie_event.dart';
import 'package:topicrevision/features/movies/presentation/bloc/movie_state.dart';

import '../../data/datasources/movie_remote_data_source.dart';

class MoviePage extends StatelessWidget {
  const MoviePage({super.key});
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider(
      create: (context) {
        final dio = Dio();
        final movieRemoteDataSource = MovieRemoteDataSource(dio);
        return MovieRepositoryImpl(movieRemoteDataSource);
      },
      child: BlocProvider(
        create: (context) {
          return MovieBloc(context.read<MovieRepositoryImpl>())
            ..add(MovieFetchRequested());
        },
        child: Scaffold(
          appBar: AppBar(title: Text("Batman Movies")),
          body: BlocBuilder<MovieBloc, MovieState>(
            builder: (context, state) {
              if (state is MovieLoading) {
                return Center(child: Text("Loading"));
              }
              if (state is MovieSuccess) {
                return ListView.builder(
                  itemCount: state.movies.length,
                  itemBuilder: (context, index) {
                    final movie = state.movies[index];
                    return ListTile(
                      title: Text(movie.id.toString()),
                      subtitle: Text(movie.title.toString()),
                    );
                  },
                );
              }

              if (state is MovieFailure) {
                return Center(child: Text(state.message));
              }
              return Center(child: Text("Unknown state"));
            },
          ),
        ),
      ),
    );
  }
}

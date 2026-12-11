import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:topicrevision/features/movies/domain/entities/movie.dart";
import "package:topicrevision/features/movies/domain/repositories/movie_repository.dart";
import "package:topicrevision/features/movies/presentation/bloc/movie_bloc.dart";
import "package:topicrevision/features/movies/presentation/bloc/movie_event.dart";
import "package:topicrevision/features/movies/presentation/bloc/movie_state.dart";

class MockMovieRepository extends Mock implements MovieRepository {}

void main() {
  late MovieBloc movieBloc;
  late MockMovieRepository mockMovieRepository;
  setUp(() {
    mockMovieRepository = MockMovieRepository();
    movieBloc = MovieBloc(mockMovieRepository);
  });
  blocTest<MovieBloc, MovieState>(
    "emits loading and success when movies are fetched successfully",
    build: () {
      when(
        () => mockMovieRepository.getMovies(),
      ).thenAnswer((_) async => [const Movie(id: 1, title: "Batman")]);
      return movieBloc;
    },
    act: (bloc) {
      bloc.add(MovieFetchRequested());
    },
    expect: () {
      return [
        MovieLoading(),
        MovieSuccess([const Movie(id: 1, title: "Batman")]),
      ];
    },
    verify: (_) {
      verify(() => mockMovieRepository.getMovies()).called(1);
    },
  );

  blocTest<MovieBloc, MovieState>(
    'emits loading and failure when fetching movies fails',

    build: () {
      when(
        () => mockMovieRepository.getMovies(),
      ).thenAnswer((_) async => throw Exception('Server error'));

      return movieBloc;
    },

    act: (bloc) {
      bloc.add(MovieFetchRequested());
    },

    expect: () => [MovieLoading(), MovieFailure('Exception: Server error')],

    verify: (_) {
      verify(() => mockMovieRepository.getMovies()).called(1);
    },
  );
}

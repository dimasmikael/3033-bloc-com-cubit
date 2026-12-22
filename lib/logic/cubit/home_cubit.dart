import 'package:bilheteria_panucci/models/movie.dart';
import 'package:bilheteria_panucci/services/movies_api.dart';
import 'package:bloc/bloc.dart';

part 'home_states.dart';

class HomeCubit extends Cubit<HomeStates> {
  HomeCubit({HomeService? service})
      : _service = service ?? HomeService(),
        super(HomeInitial());

  final HomeService _service;

  // Identifica o pedido mais recente, para ignorar respostas atrasadas.
  int _lastRequest = 0;

  Future<void> getMovies() => _load(
        _service.fetchMovies,
        'Não foi possível carregar os filmes.',
      );

  Future<void> getMoviesByGenre(String genre) => _load(
        () => _service.fetchMoviesByGenre(genre),
        'Não foi possível carregar os filmes deste gênero.',
      );

  Future<void> _load(
    Future<List<Movie>> Function() fetch,
    String errorMessage,
  ) async {
    final request = ++_lastRequest;
    emit(HomeLoading());
    try {
      final movies = await fetch();
      if (request == _lastRequest) emit(HomeSuccess(movies));
    } catch (e) {
      if (request == _lastRequest) emit(HomeError(errorMessage));
    }
  }
}

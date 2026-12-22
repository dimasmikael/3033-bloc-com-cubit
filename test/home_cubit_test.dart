import 'dart:async';

import 'package:bilheteria_panucci/logic/cubit/home_cubit.dart';
import 'package:bilheteria_panucci/models/movie.dart';
import 'package:bilheteria_panucci/services/movies_api.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeService extends HomeService {
  final all = Completer<List<Movie>>();
  final byGenre = Completer<List<Movie>>();

  @override
  Future<List<Movie>> fetchMovies() => all.future;

  @override
  Future<List<Movie>> fetchMoviesByGenre(String genre) => byGenre.future;
}

void main() {
  late FakeService service;
  late HomeCubit cubit;

  setUp(() {
    service = FakeService();
    cubit = HomeCubit(service: service);
  });

  tearDown(() => cubit.close());

  test('emite carregando e depois sucesso', () async {
    final request = cubit.getMovies();
    expect(cubit.state, isA<HomeLoading>());

    service.all.complete([]);
    await request;

    expect(cubit.state, isA<HomeSuccess>());
  });

  test('emite erro quando o serviço falha', () async {
    final request = cubit.getMoviesByGenre('Drama');
    service.byGenre.completeError(Exception('sem rede'));
    await request;

    expect(cubit.state, isA<HomeError>());
  });

  test('ignora a resposta de um pedido antigo', () async {
    final old = cubit.getMovies();
    final latest = cubit.getMoviesByGenre('Drama');

    service.byGenre.complete([]);
    await latest;
    final state = cubit.state;

    service.all.completeError(Exception('atrasado'));
    await old;

    expect(cubit.state, same(state));
  });
}

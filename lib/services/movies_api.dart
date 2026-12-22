import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:bilheteria_panucci/models/movie.dart';

class HomeService {
  static final Uri _moviesUri = Uri.parse(
      'https://raw.githubusercontent.com/alura-cursos/3033-bloc-com-cubit/main/lib/movies.json');

  Future<List<Movie>> fetchMovies() async {
    final response = await http.get(_moviesUri);

    if (response.statusCode != 200) {
      throw http.ClientException(
          'Falha ao buscar filmes: ${response.statusCode}', _moviesUri);
    }

    final json = jsonDecode(response.body);

    return List<Movie>.from(
        json['filmes'].map((elemento) => Movie.fromJson(elemento)));
  }

  Future<List<Movie>> fetchMoviesByGenre(String genre) async {
    final movies = await fetchMovies();
    return movies.where((movie) => movie.genre == genre).toList();
  }
}

import 'package:bilheteria_panucci/models/movie.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Movie.fromJson converte os campos do JSON', () {
    final movie = Movie.fromJson({
      'name': 'Inception',
      'classification': '14',
      'duration': '02h 28min',
      'sinopse': 'Sinopse',
      'genre': 'Suspense',
      'imageURI': 'https://example.com/poster.jpg',
      'sessions': ['10:00', '13:30'],
    });

    expect(movie.name, 'Inception');
    expect(movie.classification.classification, '14');
    expect(movie.genre, 'Suspense');
    expect(movie.sessions, ['10:00', '13:30']);
  });
}

import 'package:flutter/material.dart';

abstract class MyThemes {
  MyThemes();

  static final Map<String, Color> _genreColors = {
    "default": Colors.white,
    "Suspense": Colors.red,
    "Terror": Colors.yellow,
    "Comédia": Colors.green,
    "Drama": Colors.purple,
    "Ação": Colors.orange,
    "Romance": Colors.pink,
    "Documentário": Colors.brown,
    "Ficção Científica": Colors.indigo
  };

  static final Map<String, Brightness> _genreBrightness = {
    "default": Brightness.light,
    "Suspense": Brightness.dark,
    "Terror": Brightness.dark,
    "Comédia": Brightness.light,
    "Drama": Brightness.light,
    "Ação": Brightness.light,
    "Romance": Brightness.light,
    "Documentário": Brightness.light,
    "Ficção Científica": Brightness.dark
  };

  static ThemeData getTheme(String? genre) {
    // "Todos" e gêneros sem cor própria usam o tema padrão.
    final key = _genreColors.containsKey(genre) ? genre : "default";

    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: _genreColors[key],
      brightness: _genreBrightness[key],
      fontFamily: 'Poppins',
      textTheme: const TextTheme(
          displaySmall: TextStyle(
            fontSize: 16,
            overflow: TextOverflow.ellipsis,
          ),
          displayMedium: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            overflow: TextOverflow.ellipsis,
          ),
          displayLarge: TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            overflow: TextOverflow.ellipsis,
          ),
          labelMedium: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
            overflow: TextOverflow.ellipsis,
          )),
    );
  }
}

import 'package:bilheteria_panucci/logic/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bilheteria_panucci/screens/movie_screen.dart';

import '../models/movie.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({Key? key, required this.movie}) : super(key: key);
  final Movie movie;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Card(
              clipBehavior: Clip.hardEdge,
              child: SizedBox.expand(
                child: InkWell(
                    onTap: () async {
                      // Usa a cor do filme e volta à do filtro ao sair.
                      final themeCubit = context.read<ThemeCubit>();
                      final previousTheme = themeCubit.state;
                      themeCubit.changeTheme(movie.genre);

                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MovieScreen(movie: movie),
                        ),
                      );
                      themeCubit.restoreTheme(previousTheme);
                    },
                    child: movie.imageURI != null
                        ? Ink(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                  image: NetworkImage(movie.imageURI!),
                                  fit: BoxFit.cover),
                            ),
                          )
                        : Ink(
                            child: const Center(
                              child: Icon(Icons.error),
                            ),
                          )),
              )),
        ),
        Text(
          movie.name,
          style: Theme.of(context).textTheme.displaySmall,
        )
      ],
    );
  }
}

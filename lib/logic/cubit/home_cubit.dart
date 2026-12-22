import 'package:bilheteria_panucci/models/movie.dart';
import 'package:bilheteria_panucci/services/movies_api.dart';
import 'package:bloc/bloc.dart';

part  'home_states.dart';

class HomeCubit extends Cubit<HomeStates>{
  HomeCubit() : super(HomeInitial());

  final HomeService _service = HomeService();

  Future<void> getMovies() async {
    emit(HomeLoading());
    try {
      final movies = await _service.fetchMovies();
      emit(HomeSuccess(movies));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }
}



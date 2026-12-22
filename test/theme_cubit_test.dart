import 'package:bilheteria_panucci/logic/cubit/theme_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('muda a cor conforme o gênero e volta ao padrão em "Todos"', () {
    final cubit = ThemeCubit();
    addTearDown(cubit.close);
    final standard = cubit.state.colorScheme.primary;

    cubit.changeTheme('Terror');
    expect(cubit.state.colorScheme.primary, isNot(standard));

    cubit.changeTheme('Todos');
    expect(cubit.state.colorScheme.primary, standard);
  });
}

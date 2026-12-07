import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeCubit', () {
    blocTest<HomeCubit, HomeState>(
      'emits [HomeLoaded] when load is called',
      build: HomeCubit.new,
      act: (cubit) => cubit.load(),
      expect: () => const [HomeState.loaded()],
    );
  });
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_state.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit for the placeholder Home screen.
@injectable
class HomeCubit extends Cubit<HomeState> with LoggerMixin<HomeCubit> {
  new() : super(const HomeState.initial());

  /// Initializes the placeholder Home screen state.
  void load() {
    log.info('Loading placeholder Home screen');
    emit(const HomeState.loaded());
  }
}

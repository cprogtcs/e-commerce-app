import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/util/app_enums.dart';

part 'new_card_event.dart';
part 'new_card_state.dart';

class NewCardBloc extends Bloc<NewCardEvent, NewCardState> {
  NewCardBloc() : super(const NewCardState()) {
    on<AddCardPressed>((event, emit) async {
      emit(state.copyWith(status: BaseStatus.loading));
      try {
        // Simulate API call
        await Future.delayed(const Duration(seconds: 2));
        emit(state.copyWith(status: BaseStatus.success));
      } catch (e) {
        emit(state.copyWith(status: BaseStatus.error, errorMessage: e.toString()));
      }
    });
  }
}

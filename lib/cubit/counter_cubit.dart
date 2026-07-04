import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutterxblock/cubit/counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterState(counterValue: 0));

  void increment() {
    int newValue = state.counterValue + 1;
    if (newValue == 10) {
      emit(
        CounterState(counterValue: newValue, message: "Congrates, you hit 10!"),
      );
    } else {
        emit(CounterState(counterValue: newValue));
    }

  }

  void decrement() {
    if (state.counterValue>0) {
      emit(CounterState(counterValue: state.counterValue - 1));
    }
  }

  void reset() {
    emit(CounterState(counterValue: 0));
  }
}

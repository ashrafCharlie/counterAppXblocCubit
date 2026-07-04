import 'package:equatable/equatable.dart';

class CounterState extends Equatable {
  final int counterValue ;
  final String message;
 const CounterState({required this.counterValue,this.message = ''});

@override
  List<Object?> get props => [counterValue,message];
}

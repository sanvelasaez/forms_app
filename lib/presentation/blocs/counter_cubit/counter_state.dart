part of 'counter_cubit.dart';

// La diferencia de cubit con bloc es que el estado del cubit es una clase normal, 
// mientras que el estado del bloc es una clase sellada (sealed class) 
// con diferentes estados (CounterInitial, CounterLoading, CounterLoaded, etc). 
// En el cubit, el estado es una sola clase con diferentes propiedades que pueden cambiar, 
// mientras que en el bloc, cada estado es una clase diferente con sus propias propiedades.
class CounterState extends Equatable {
  final int counter;
  final int transactionCounter;

  const CounterState({this.counter = 0, this.transactionCounter = 0});

  CounterState copyWith({int? counter, int? transactionCounter}) {
    return CounterState(
      counter: counter ?? this.counter,
      transactionCounter: transactionCounter ?? this.transactionCounter,
    );
  }
  
  @override
  List<Object?> get props => [counter, transactionCounter];
}

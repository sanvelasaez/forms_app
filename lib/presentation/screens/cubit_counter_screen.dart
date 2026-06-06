import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:forms_app/presentation/blocs/counter_cubit/counter_cubit.dart';

class CubitCounterScreen extends StatelessWidget {
  const CubitCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _CubitCounterScreen(),
    );
  }
}

class _CubitCounterScreen extends StatelessWidget {
  const _CubitCounterScreen();

  @override
  Widget build(BuildContext context) {
    // Sustituido por context.select para escuchar solo el valor que nos interesa
    // final counterState = context.watch<CounterCubit>().state;

    return Scaffold(
      appBar: AppBar(
        // En vez de escuchar todo el estado (context.watch<CounterCubit>().state),
        // solo escuchamos el valor que nos interesa para el título
        title: context.select(
          (CounterCubit value) =>
              Text('Transactions: ${value.state.transactionCounter}'),
        ),
        actions: [
          IconButton(
            onPressed: () => context.read<CounterCubit>().resetCounter(),
            icon: const Icon(Icons.refresh_outlined),
          ),
        ],
      ),
      body: Center(
        child: BlocBuilder<CounterCubit, CounterState>(
          // buildWhen solamente se debe usar para aplicar lógica extra
          // buildWhen: (previous, current) => previous.counter != current.counter,
          builder: (context, state) {
            print('Rebuilding Counter Text');
            return Text('Counter Value: ${state.counter}');
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 1,
            onPressed: () => context.read<CounterCubit>().incrementCounter(3),
            child: const Text('+3'),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 2,
            onPressed: () => context.read<CounterCubit>().incrementCounter(2),
            child: const Text('+2'),
          ),
          SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 3,
            onPressed: () => context.read<CounterCubit>().incrementCounter(1),
            child: const Text('+1'),
          ),
        ],
      ),
    );
  }
}

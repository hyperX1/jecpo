import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'internet_connectivity_cubit.dart';

class ConnectionListener extends StatelessWidget {
  final Widget child;

  const ConnectionListener({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ConnectionCubit, ConnectionStatus>(
      listener: (BuildContext context, ConnectionStatus state) {  },
      child: child,
    );
  }
}

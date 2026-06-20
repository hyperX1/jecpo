import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardBloc extends Cubit<int>{
  DashboardBloc():super(0);

  final _currentIndex=ValueNotifier(0);

  changePage(int index){
    _currentIndex.value=index;
  }

  ValueNotifier<int> get currentIndex=>_currentIndex;
}
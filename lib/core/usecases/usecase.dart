import 'package:equatable/equatable.dart';
import 'package:jecpoapp/core/common/model/app_result_state.dart';

abstract class UseCase<T, Params> {
  Future<AppResultState> call(Params params);
}

class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
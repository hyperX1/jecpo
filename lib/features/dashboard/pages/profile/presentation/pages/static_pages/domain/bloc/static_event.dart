part of 'static_bloc.dart';

sealed class StaticEvent extends Equatable {
  const StaticEvent();

  @override
  List<Object> get props => [];
}

class TermsAndConditionsEvent extends StaticEvent {}
class PrivacyAndPolicyEvent extends StaticEvent {}
class RefundPolicyEvent extends StaticEvent {}
class FaqsEvent extends StaticEvent {}
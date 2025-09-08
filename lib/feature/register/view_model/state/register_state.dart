part of '../register_view_model.dart';

class RegisterState extends Equatable {
  const RegisterState({this.isLoading = false});
  final bool isLoading;

  RegisterState copyWith({bool? isLoading}) {
    return RegisterState(
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [isLoading];
}

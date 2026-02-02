part of 'shoe_bloc.dart';

abstract class ShoeState extends Equatable {
  const ShoeState();
  
  @override
  List<Object> get props => [];
}

class ShoeInitial extends ShoeState {}

class ShoeLoading extends ShoeState {}

class ShoeLoaded extends ShoeState {
  final List<ShoeModel> shoes;
  
  const ShoeLoaded(this.shoes);
  
  @override
  List<Object> get props => [shoes];
}

class ShoeError extends ShoeState {
  final String message;
  
  const ShoeError(this.message);
  
  @override
  List<Object> get props => [message];
}

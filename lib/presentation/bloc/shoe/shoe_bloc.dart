import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/shoe_model.dart';
import '../../../domain/usecases/shoe/get_shoes_usecase.dart';

part 'shoe_event.dart';
part 'shoe_state.dart';

class ShoeBloc extends Bloc<ShoeEvent, ShoeState> {
  final GetShoesUseCase getShoesUseCase;
  
  ShoeBloc({required this.getShoesUseCase}) : super(ShoeInitial()) {
    on<LoadShoes>(_onLoadShoes);
    on<FilterShoes>(_onFilterShoes);
  }
  
  Future<void> _onLoadShoes(
    LoadShoes event,
    Emitter<ShoeState> emit,
  ) async {
    emit(ShoeLoading());
    
    final result = await getShoesUseCase(GetShoesParams(
      brand: event.brand,
      minSize: event.minSize,
      maxSize: event.maxSize,
      minPrice: event.minPrice,
      maxPrice: event.maxPrice,
    ));
    
    emit(result.fold(
      (failure) => ShoeError(failure.message),
      (shoes) => ShoeLoaded(shoes),
    ));
  }
  
  Future<void> _onFilterShoes(
    FilterShoes event,
    Emitter<ShoeState> emit,
  ) async {
    emit(ShoeLoading());
    
    final result = await getShoesUseCase(GetShoesParams(
      brand: event.brand,
      minSize: event.minSize,
      maxSize: event.maxSize,
      minPrice: event.minPrice,
      maxPrice: event.maxPrice,
    ));
    
    emit(result.fold(
      (failure) => ShoeError(failure.message),
      (shoes) => ShoeLoaded(shoes),
    ));
  }
}

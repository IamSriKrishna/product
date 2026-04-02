import 'package:equatable/equatable.dart';

abstract class ProductEvent extends Equatable {}

final class GetProduct extends ProductEvent {
  @override
  List<Object?> get props => [];
}

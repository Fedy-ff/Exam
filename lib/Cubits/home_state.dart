
import 'package:foodgo/Models/R_Model.dart';

abstract class HomeState {}
 

 class HomeLoadingState extends HomeState {}

  class HomeErrorState extends HomeState {}

   class HomeSuccessState extends HomeState {
final RModel foods;
HomeSuccessState({required this.foods});
   }
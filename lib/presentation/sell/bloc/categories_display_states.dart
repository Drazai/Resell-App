import 'package:cloud_firestore/cloud_firestore.dart';

abstract class ChooseCatDisplayState {}

class ChooseCatLoading extends ChooseCatDisplayState {}

class ChooseCatLoaded extends ChooseCatDisplayState {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> category;
  ChooseCatLoaded({required this.category});
}

class ChooseCatLoadFailure extends ChooseCatDisplayState {
  final String message;

  ChooseCatLoadFailure({required this.message});
}

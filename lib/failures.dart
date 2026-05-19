import 'package:equatable/equatable.dart';

abstract class AppFailure extends Equatable {
  final String message;
  const AppFailure(this.message);

  @override
  List<Object> get props => [message];
}

class AuthFailure extends AppFailure {
  const AuthFailure(super.message);
}

class NetworkFailure extends AppFailure {
  const NetworkFailure(super.message);
}

class FirestoreFailure extends AppFailure {
  const FirestoreFailure(super.message);
}

class StorageFailure extends AppFailure {
  const StorageFailure(super.message);
}

class ValidationFailure extends AppFailure {
  const ValidationFailure(super.message);
}

class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure([String message = 'Error inesperado'])
      : super(message);
}
part of 'contact_bloc.dart';

sealed class ContactState {}

final class ContactInitial extends ContactState {}

final class ContactLoading extends ContactState {}

final class ContactLoaded extends ContactState {
  final List<Map<String, String>> contactList;
  ContactLoaded(this.contactList);
}

final class ContactError extends ContactState {
  final String errorMessage;
  ContactError(this.errorMessage);
}

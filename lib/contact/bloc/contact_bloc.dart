import 'package:bloc_app/data/demo_data.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'contact_event.dart';
part 'contact_state.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactBloc() : super(ContactInitial()) {
    on<LoadContact>((event, emit) async {
      emit(ContactLoading());
      await Future.delayed(Duration(seconds: 1));
      emit(ContactLoaded(contactData));
    });
  }
}

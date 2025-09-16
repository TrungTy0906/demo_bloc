import 'package:bloc_app/data/demo_data.dart';
import 'package:bloc_app/login/bloc/contact_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: Text("Contact")),
      body: BlocBuilder<ContactBloc, ContactState>(
        builder: (context, state) {
          if (state is ContactLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is ContactLoaded) {
            return ListView.builder(
              itemCount: state.contactList.length,
              itemBuilder: (context, index) {
                final contact = contactData[index];
                return ListTile(
                  leading: Icon(Icons.person, color: Colors.blue),
                  title: Text(contact["name"]!),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.phone,
                            size: 16,
                            color: Colors.green,
                          ),
                          const SizedBox(width: 4),
                          Text(contact["phone"]!),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.email, size: 16, color: Colors.red),
                          const SizedBox(width: 4),
                          Text(contact["email"]!),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.link,
                            size: 16,
                            color: Colors.blueGrey,
                          ),
                          const SizedBox(width: 4),
                          Text(contact["linkedin"]!),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const Center(child: Text("No data"));
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ContactScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Contact")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Text("Email: info@tfg.com\nPhone: 9876543210"),
      ),
    );
  }
}
import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  final String name;
  final String email;

  const ProfileScreen({
    super.key,
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: Center(child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisAlignment: MainAxisAlignment.center,
          children: [CircleAvatar(radius: 40,child: Text(name.isNotEmpty?name[0]:""),),
          const SizedBox(height: 15),
            Text(name, style: const TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
            const SizedBox(height: 5),
            Text(email),],),),
            
        ),
      );
  
  }
}
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:tfg/home_screen.dart';
class RegisterScreen extends StatefulWidget {
  final VoidCallback onRegister;

  const RegisterScreen({super.key, required this.onRegister});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  bool showPassword = false;
  bool showConfirmPassword = false;

  InputDecoration input(String label, IconData icon, {Widget? suffix}) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white.withOpacity(0.9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  /// ✅ FIRESTORE SAVE
  Future<void> saveUser() async {
    await FirebaseFirestore.instance.collection('users').add({
      "name": name.text,
      "email": email.text,
      "phone": phone.text,
      "password": password.text,
      "created_at": DateTime.now(),
    });
  }

  /// REGISTER
  void register() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      await saveUser(); // ✅ Firestore save

      widget.onRegister();

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text("Success"),
          content: const Text("Data saved in Firebase!"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=>HomeScreen(isLoggedIn: true, onLogin: (){},onLogout: (){},name:name.text,email:email.text,)),);
               
              },
              child: const Text("OK"),
            )
          ],
        ),
      );
    } catch (e) {
      print(e);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error saving data")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.4),
          child: Center(
            child: Container(
              width: 500,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Form(
                key: _formKey,
                child: ListView(
                  shrinkWrap: true,
                  children: [

                    const Text(
                      "Create Account 🚀",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),

                    const SizedBox(height: 20),

                    TextFormField(
                      controller: name,
                      decoration: input("Full Name", Icons.person),
                      validator: (v) =>
                          v == null || v.isEmpty ? "Enter name" : null,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: email,
                      decoration: input("Email", Icons.email),
                      validator: (v) =>
                          v != null && v.contains("@")
                              ? null
                              : "Invalid email",
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: phone,
                      decoration: input("Phone", Icons.phone),
                      validator: (v) =>
                          v != null && v.length >= 10
                              ? null
                              : "Invalid phone",
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: password,
                      obscureText: !showPassword,
                      decoration: input(
                        "Password",
                        Icons.lock,
                        suffix: IconButton(
                          icon: Icon(showPassword
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              showPassword = !showPassword;
                            });
                          },
                        ),
                      ),
                      validator: (v) =>
                          v != null && v.length >= 6
                              ? null
                              : "Min 6 characters",
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: confirmPassword,
                      obscureText: !showConfirmPassword,
                      decoration: input(
                        "Confirm Password",
                        Icons.lock,
                        suffix: IconButton(
                          icon: Icon(showConfirmPassword
                              ? Icons.visibility
                              : Icons.visibility_off),
                          onPressed: () {
                            setState(() {
                              showConfirmPassword =
                                  !showConfirmPassword;
                            });
                          },
                        ),
                      ),
                      validator: (v) =>
                          v == password.text
                              ? null
                              : "Passwords do not match",
                    ),

                    const SizedBox(height: 25),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 176, 165, 196),
                        minimumSize:
                            const Size(double.infinity, 50),
                      ),
                      onPressed: register,
                      child: const Text("Register"),
                    ),

                    const SizedBox(height: 10),

                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text("Already have an account? Login"),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
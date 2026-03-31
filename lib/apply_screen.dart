import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ApplyScreen extends StatefulWidget {
  final Map<String, String> job;

  const ApplyScreen({
    super.key,
    required this.job,
  });

  @override
  State<ApplyScreen> createState() => _ApplyScreenState();
}

class _ApplyScreenState extends State<ApplyScreen> {
  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final location = TextEditingController();
  final skills = TextEditingController();
  final message = TextEditingController();

  String experience = "Fresher";
  String education = "B.Tech";

  Future<void> sendEmail() async {
    final uri = Uri.parse(
      "mailto:hr@tfgorg.com"
      "?subject=Application for ${widget.job["title"]}"
      "&body=Name: ${name.text}"
      "%0AEmail: ${email.text}"
      "%0APhone: ${phone.text}"
      "%0ALocation: ${location.text}"
      "%0A%0AEducation: $education"
      "%0AExperience: $experience"
      "%0A%0ASkills: ${skills.text}"
      "%0A%0AMessage: ${message.text}"
      "%0A%0A(Attach your resume)"
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  void submit() async {
    if (!_formKey.currentState!.validate()) return;

    await sendEmail();

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Application Ready"),
        content: const Text(
          "Email opened.\nAttach your resume and send.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("OK"),
          )
        ],
      ),
    );
  }

  InputDecoration input(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Apply - ${widget.job["title"]}"),
      ),

      body: Center(
        child: Container(
          width: 550,
          padding: const EdgeInsets.all(25),

          child: Form(
            key: _formKey,
            child: ListView(
              children: [

                /// TITLE
                Text(
                  "Applying for ${widget.job["title"]}",
                  style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                /// NAME
                TextFormField(
                  controller: name,
                  decoration: input("Full Name"),
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter name" : null,
                ),

                const SizedBox(height: 15),

                /// EMAIL
                TextFormField(
                  controller: email,
                  decoration: input("Email"),
                  validator: (v) =>
                      v != null && v.contains("@") ? null : "Invalid email",
                ),

                const SizedBox(height: 15),

                /// PHONE
                TextFormField(
                  controller: phone,
                  decoration: input("Phone Number"),
                  validator: (v) =>
                      v != null && v.length >= 10 ? null : "Invalid phone",
                ),

                const SizedBox(height: 15),

                /// LOCATION
                TextFormField(
                  controller: location,
                  decoration: input("Current Location"),
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter location" : null,
                ),

                const SizedBox(height: 15),

                /// EDUCATION
                DropdownButtonFormField<String>(
                  value: education,
                  decoration: input("Education"),
                  items: ["B.Tech", "M.Tech", "B.Sc", "Other"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => education = v);
                  },
                ),

                const SizedBox(height: 15),

                /// EXPERIENCE
                DropdownButtonFormField<String>(
                  value: experience,
                  decoration: input("Experience"),
                  items: ["Fresher", "1-2 Years", "3+ Years"]
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e),
                          ))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => experience = v);
                  },
                ),

                const SizedBox(height: 15),

                /// SKILLS
                TextFormField(
                  controller: skills,
                  decoration: input("Skills (Flutter, Python, etc)"),
                  validator: (v) =>
                      v == null || v.isEmpty ? "Enter skills" : null,
                ),

                const SizedBox(height: 15),

                /// MESSAGE
                TextFormField(
                  controller: message,
                  maxLines: 3,
                  decoration: input("Why should we hire you?"),
                ),

                const SizedBox(height: 25),

                /// SUBMIT
                ElevatedButton(
                  onPressed: submit,
                  child: const Text("Submit Application"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
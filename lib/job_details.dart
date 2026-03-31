import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'apply_screen.dart';
import 'login_screen.dart'; // ✅ added

class JobDetailsScreen extends StatelessWidget {
  final Map<String, String> job;
  final bool isLoggedIn;
  final VoidCallback onLogin;

  const JobDetailsScreen({
    super.key,
    required this.job,
    required this.isLoggedIn,
    required this.onLogin,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: Text(job["title"]!),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// LEFT SIDE
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// HEADER
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1D2671), Color(0xFFC33764)],
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(job["title"]!,
                              style: GoogleFonts.poppins(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white)),
                          const SizedBox(height: 10),
                          Text("Salary: ${job["salary"]}",
                              style: const TextStyle(color: Colors.white70)),
                          const Text("Location: Remote",
                              style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    sectionCard(
                      "Job Description",
                      getDescription(job["title"]!),
                    ),

                    sectionCard(
                      "Required Skills",
                      getSkills(job["title"]!),
                    ),

                    sectionCard(
                      "Responsibilities",
                      getResponsibilities(job["title"]!),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 30),

              /// RIGHT SIDE
              Expanded(
                flex: 1,
                child: Column(
                  children: [

                    /// APPLY CARD
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 10)
                        ],
                      ),
                      child: Column(
                        children: [
                          const Text("Apply for this job"),
                          const SizedBox(height: 10),

                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black,
                              minimumSize: const Size(double.infinity, 45),
                            ),

                            /// ✅ FIXED LOGIN FLOW
                            onPressed: () async {
                              if (!isLoggedIn) {
                                final result = await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => LoginScreen(
                                        onLogin: (){
                                          Navigator.pop(context, true);
                                        },
                                      )),
                                );

                                if (result == true) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ApplyScreen(job: job),
                                    ),
                                  );
                                }
                              } else {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ApplyScreen(job: job),
                                  ),
                                );
                              }
                            },

                            child: const Text("Apply Now"),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// WHY JOIN
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(color: Colors.black12, blurRadius: 10)
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Why join TFG?",
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 10),
                          Text("• Real-time projects"),
                          Text("• Skill development"),
                          Text("• Career growth"),
                          Text("• Supportive team"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// CARD
  Widget sectionCard(String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 10)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),
          Text(content),
        ],
      ),
    );
  }

  /// DATA
  String getDescription(String role) {
    if (role == "Flutter Developer") {
      return "Build modern mobile apps using Flutter. Work on UI/UX, APIs, and performance optimization.";
    } else if (role == "Python Intern") {
      return "Work on backend development, APIs, and data handling using Python.";
    } else {
      return "Develop user interfaces and improve web experience.";
    }
  }

  String getSkills(String role) {
    if (role == "Flutter Developer") {
      return "Flutter, Dart, Firebase, REST APIs";
    } else if (role == "Python Intern") {
      return "Python, Django/Flask, SQL";
    } else {
      return "HTML, CSS, JavaScript, React";
    }
  }

  String getResponsibilities(String role) {
    if (role == "Flutter Developer") {
      return "• Build mobile apps\n• Fix bugs\n• Improve UI\n• Integrate APIs";
    } else if (role == "Python Intern") {
      return "• Develop backend\n• Write APIs\n• Handle data\n• Debug code";
    } else {
      return "• Build UI\n• Improve design\n• Optimize performance";
    }
  }
}
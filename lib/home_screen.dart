import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'login_screen.dart';
import 'job_details.dart';
import 'about_screen.dart';
import 'contact_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  final bool isLoggedIn;
  final VoidCallback onLogin;
  final VoidCallback onLogout;
  final String name;
  final String email;

  const HomeScreen({
    super.key,
    required this.isLoggedIn,
    required this.onLogin,
    required this.onLogout,
    required this.name,
    required this.email,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  /// ✅ CORRECT LOGOUT
  void logout() {
    widget.onLogout();
  }

  String searchText = "";

  final List<Map<String, String>> jobs = [
    {
      "title": "Flutter Developer",
      "desc": "Build modern mobile applications",
      "salary": "₹4 - ₹6 LPA",
    },
    {
      "title": "Python Intern",
      "desc": "Backend development and APIs",
      "salary": "₹10K - ₹20K",
    },
    {
      "title": "Frontend Developer",
      "desc": "Create responsive UI",
      "salary": "₹3 - ₹5 LPA",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final filteredJobs = jobs.where((job) {
      final title = job["title"]!.toLowerCase();
      final desc = job["desc"]!.toLowerCase();
      return title.contains(searchText) || desc.contains(searchText);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// NAVBAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  /// LOGO
                  Row(
                    children: [
                      Image.asset("assets/logo.jpg", height: 30),
                      const SizedBox(width: 10),
                      Text("TFG Careers",
                          style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600)),
                    ],
                  ),

                  /// MENU
                  Row(
                    children: [
                      navItem("Jobs", () {}),

                      navItem("About", () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AboutScreen()),
                        );
                      }),

                      navItem("Contact", () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => ContactScreen()),
                        );
                      }),

                      /// 🔥 PROFILE DROPDOWN
                      widget.isLoggedIn
                          ? Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == "profile") {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => ProfileScreen(
                                          name: widget.name,
                                          email: widget.email,
                                        ),
                                      ),
                                    );
                                  } else if (value == "logout") {
                                    logout();
                                  }
                                },
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.blue,
                                  child: Text(
                                    widget.name.isNotEmpty
                                        ? widget.name[0].toUpperCase()
                                        : "",
                                    style: const TextStyle(
                                        color: Colors.white),
                                  ),
                                ),
                                itemBuilder: (context) => [
                                  const PopupMenuItem(
                                    value: "profile",
                                    child: Text("Profile"),
                                  ),
                                  const PopupMenuItem(
                                    value: "logout",
                                    child: Text("Logout"),
                                  ),
                                ],
                              ),
                            )
                          : navItem("Login", () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => LoginScreen(
                                    onLogin: widget.onLogin,
                                  ),
                                ),
                              );
                            }),
                    ],
                  )
                ],
              ),
            ),

            /// HERO
            Container(
              height: 320,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1D2671), Color(0xFFC33764)],
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 60),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text("Build Your Career\nWith TFG",
                        style: GoogleFonts.poppins(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),

                    const SizedBox(height: 10),

                    Text(
                      "Find your dream job and grow with real-world projects.",
                      style: GoogleFonts.poppins(color: Colors.white70),
                    ),

                    const SizedBox(height: 20),

                    /// SEARCH
                    Row(
                      children: [
                        Container(
                          width: 350,
                          padding:
                              const EdgeInsets.symmetric(horizontal: 15),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                searchText = value.toLowerCase();
                              });
                            },
                            decoration: const InputDecoration(
                              border: InputBorder.none,
                              hintText: "Search jobs...",
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.black),
                          onPressed: () {},
                          child: const Text("Search"),
                        )
                      ],
                    )
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            /// JOB LIST
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Open Positions",
                      style: GoogleFonts.poppins(
                          fontSize: 24,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),

                  filteredJobs.isEmpty
                      ? const Text("No jobs found")
                      : Column(
                          children: filteredJobs
                              .map((job) => jobCard(context, job))
                              .toList(),
                        ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget navItem(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Text(
          text,
          style: GoogleFonts.poppins(),
        ),
      ),
    );
  }

  Widget jobCard(BuildContext context, Map<String, String> job) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(job["title"]!,
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold)),
                Text(job["desc"]!),
                Text(job["salary"]!),
              ],
            ),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => JobDetailsScreen(
                    job: job,
                    isLoggedIn: widget.isLoggedIn,
                    onLogin: widget.onLogin,
                  ),
                ),
              );
            },
            child: const Text("Apply"),
          )
        ],
      ),
    );
  }
}
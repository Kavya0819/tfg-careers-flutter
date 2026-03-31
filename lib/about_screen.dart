import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text("About TFG"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [

            /// HERO SECTION
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 60),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1D2671), Color(0xFFC33764)],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Who We Are",
                    style: GoogleFonts.poppins(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    "Threshing Floor Group (TFG) is a fast-growing technology company focused on building real-world digital solutions.\n\n"
                    "We work with modern technologies like Flutter, Python, Artificial Intelligence, and Web Development to create impactful products.\n\n"
                    "We are passionate about helping students and fresh graduates gain hands-on experience through real-time projects. Our goal is to transform learners into confident professionals ready for the industry.",
                    style: GoogleFonts.poppins(
                        color: Colors.white70,
                        height: 1.6),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// CONTENT
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: Column(
                children: [

                  sectionCard(
                    "About TFG",
                    "TFG bridges the gap between academic learning and industry requirements.\n\n"
                    "Many students learn theory but struggle with real-world applications. At TFG, we solve this by providing practical exposure, mentorship, and live project experience.\n\n"
                    "We build applications, train developers, and create an environment where innovation meets execution.",
                  ),

                  sectionCard(
                    "Our Mission",
                    "Our mission is to empower students and freshers with real-time project experience and industry-relevant skills.\n\n"
                    "We focus on practical learning, teamwork, and career growth.",
                  ),

                  sectionCard(
                    "Our Vision",
                    "We aim to become a leading technology platform known for innovation and quality.\n\n"
                    "Our vision is to create industry-ready professionals who can solve real-world problems confidently.",
                  ),

                  sectionCard(
                    "What We Do",
                    "• Real-time projects\n"
                    "• Internship opportunities\n"
                    "• Mobile & Web app development\n"
                    "• AI-based solutions\n"
                    "• Career guidance and mentorship",
                  ),

                  sectionCard(
                    "Why Choose Us",
                    "• Real-time project experience\n"
                    "• Industry-relevant skills\n"
                    "• Guidance from experienced developers\n"
                    "• Practical learning approach\n"
                    "• Career growth support\n\n"
                    "We don’t just teach — we help you build your future.",
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// CARD
  Widget sectionCard(String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(25),
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.white, Color(0xFFF0F2F5)],
        ),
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
                  fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(
            content,
            style: GoogleFonts.poppins(height: 1.5),
          ),
        ],
      ),
    );
  }
}
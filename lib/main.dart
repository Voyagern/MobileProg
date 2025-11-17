import 'package:flutter/material.dart';
import 'course_display.dart';

void main() {
  runApp(const FlutterApp());
}

class FlutterApp extends StatelessWidget {
  const FlutterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Design Courses',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(fontFamily: 'Plus Jakarta Sans'),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔝 Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Welcome ",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                  ),
                  Icon(Icons.notifications_none_rounded, color: Color(0xFF00707E)),
                ],
              ),
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Text(
                  "Sidra",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00707E),
                  ),
                ),
              ),
              SizedBox(height: height * 0.02),

              // 🔍 Search bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Text('Search', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),

              SizedBox(height: height * 0.03),

              // 📺 Continue Watching
              const Text(
                "Continue Watching",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF00434C),
                ),
              ),
              SizedBox(height: height * 0.02),
              _buildCourseCard(
                context,
                image: "assets/img/laptop.jpg",
                title: "UI/UX Design Essentials",
                subtitle: "Tech Innovations University",
                progress: 0.79,
                rating: 4.9,
              ),
              SizedBox(height: height * 0.02),
              _buildCourseCard(
                context,
                image: "assets/img/tableta.jpg",
                title: "Graphic Design Fundamentals",
                subtitle: "Creative Arts Institute",
                progress: 0.35,
                rating: 4.7,
              ),

              SizedBox(height: height * 0.04),

              // 📚 Categories
              _buildSectionHeader("Categories"),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _buildCategoryChip("Graphic Design"),
                  _buildCategoryChip("User Interface"),
                  _buildCategoryChip("User Experience"),
                ],
              ),

              SizedBox(height: height * 0.04),

              // 💡 Suggestions
              _buildSectionHeader("Suggestions for You"),
              SizedBox(
                height: height * 0.25,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildSmallCourse("Typography & Layout Design", "assets/img/laptopcurs.jpg", 4.7),
                    _buildSmallCourse("Branding and Identity Design", "assets/img/curs2.jpg", 4.4),
                    _buildSmallCourse("Web Design Fundamentals", "assets/img/curs3.jpg", 4.9),
                  ],
                ),
              ),

              SizedBox(height: height * 0.04),

              // 🏆 Top Courses
              _buildSectionHeader("Top Courses"),
              SizedBox(
                height: height * 0.25,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildSmallCourse("Animation and Motion Graphics", "assets/img/curs4.jpg", 4.7),
                    _buildSmallCourse("Game Design and Development", "assets/img/curs5.jpg", 4.4),
                    _buildSmallCourse("Product Design and Innovation", "assets/img/curs6.jpg", 4.9),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🧩 UI COMPONENTS
  static Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Color(0xFF00434C),
          ),
        ),
        const Text(
          "See All",
          style: TextStyle(
            color: Colors.grey,
            decoration: TextDecoration.underline,
          ),
        ),
      ],
    );
  }

  static Widget _buildCategoryChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF00707E)),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFF00434C), fontWeight: FontWeight.w500),
      ),
    );
  }

  static Widget _buildCourseCard(BuildContext context,
      {required String image, required String title, required String subtitle, required double progress, required double rating}) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              bottomLeft: Radius.circular(12),
            ),
            child: Image.asset(image, width: width * 0.3, height: 100, fit: BoxFit.cover),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF00434C))),
                const SizedBox(height: 3),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF00707E))),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.star, color: Colors.teal, size: 14),
                    Text(" $rating", style: const TextStyle(fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 5),
                LinearProgressIndicator(
                  value: progress,
                  color: const Color(0xFF00707E),
                  backgroundColor: Colors.grey.shade300,
                  minHeight: 6,
                ),
                const SizedBox(height: 4),
                Text('${(progress * 100).toInt()}% Completed', style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ]),
            ),
          )
        ],
      ),
    );
  }

  static Widget _buildSmallCourse(String title, String image, double rating) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          if (title == "Typography & Layout Design") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CourseDisplay(courseTitle: title),
              ),
            );
          }
        },
        child: Container(
          width: 150,
          margin: const EdgeInsets.only(right: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black.withOpacity(0.6), Colors.transparent],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.tealAccent, size: 14),
                        Text(' $rating', style: const TextStyle(color: Colors.white, fontSize: 11)),
                      ],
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

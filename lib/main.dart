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
      title: 'Responsive Lab2 - Local Images',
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
      appBar: AppBar(
        backgroundColor: Colors.teal[800],
        title: const Text(
          'Welcome Sidra',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: width * 0.05, vertical: height * 0.02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔍 Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(50),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Row(
                children: const [
                  Icon(Icons.search, color: Colors.grey),
                  SizedBox(width: 10),
                  Text('Search', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),

            SizedBox(height: height * 0.03),

            const Text(
              'Continue Watching',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF00434C)),
            ),
            SizedBox(height: height * 0.02),

            _buildCourseCard(
              context,
              image: "assets/img/laptop.jpg",
              title: "UI/UX Design Essentials",
              subtitle: "Tech Innovations University",
              progress: 0.79,
            ),
            SizedBox(height: height * 0.02),
            _buildCourseCard(
              context,
              image: "assets/img/tableta.jpg",
              title: "Graphic Design Fundamentals",
              subtitle: "Creative Arts Institute",
              progress: 0.35,
            ),

            SizedBox(height: height * 0.04),

            // 📂 Categories Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Categories',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF00434C)),
                ),
                Text('See All', style: TextStyle(decoration: TextDecoration.underline, color: Colors.grey)),
              ],
            ),
            SizedBox(height: height * 0.02),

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

            // 💡 Suggestions Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Suggestions for You',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF00434C)),
                ),
                Text('See All', style: TextStyle(decoration: TextDecoration.underline, color: Colors.grey)),
              ],
            ),
            SizedBox(height: height * 0.02),
            SizedBox(
              height: height * 0.28,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildSmallCourse("Typography & Layout Design", "assets/img/laptopcurs.jpg"),
                  _buildSmallCourse("Branding & Identity Design", "assets/img/curs2.jpg"),
                  _buildSmallCourse("Web Design Fundamentals", "assets/img/curs3.jpg"),
                ],
              ),
            ),

            SizedBox(height: height * 0.04),

            // 🏆 Top Courses Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Top Courses',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF00434C)),
                ),
                Text('See All', style: TextStyle(decoration: TextDecoration.underline, color: Colors.grey)),
              ],
            ),
            SizedBox(height: height * 0.02),
            SizedBox(
              height: height * 0.28,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildSmallCourse("Animation & Motion Graphics", "assets/img/curs4.jpg"),
                  _buildSmallCourse("Game Design & Development", "assets/img/curs5.jpg"),
                  _buildSmallCourse("Product Design & Innovation", "assets/img/curs6.jpg"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🧱 COMPONENTE UI

  static Widget _buildCategoryChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF00707E), width: 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Color(0xFF00434C), fontSize: 14),
      ),
    );
  }

  static Widget _buildCourseCard(
      BuildContext context, {
        required String image,
        required String title,
        required String subtitle,
        required double progress,
      }) {
    final width = MediaQuery.of(context).size.width;

    return Container(
      width: width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black12, offset: Offset(0, 2))],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
            child: Image.asset(image, width: width * 0.3, height: 100, fit: BoxFit.cover),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF00434C))),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF00707E))),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: progress,
                  color: const Color(0xFF00707E),
                  backgroundColor: Colors.grey.shade300,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(5),
                ),
                const SizedBox(height: 4),
                Text('${(progress * 100).toInt()}% Completed',
                    style: const TextStyle(fontSize: 10, color: Colors.grey)),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildSmallCourse(String title, String imagePath) {
    return GestureDetector(
      onTap: () {
        // doar la Typography & Layout mergem pe pagina nouă
        if (title == "Typography & Layout Design") {
          // navigare spre CourseDisplay.dart
          // contextul trebuie să vină dintr-un builder
        }
      },
      child: Builder(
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
              color: Colors.teal[50],
              image: DecorationImage(
                image: AssetImage(imagePath),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.25),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

}

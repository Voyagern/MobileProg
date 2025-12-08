import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/home_controller.dart';
import 'course_display.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------------- HEADER ----------------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Welcome ${controller.username}",
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF00434C),
                    ),
                  ),
                  const Icon(
                    Icons.notifications_none,
                    size: 28,
                    color: Color(0xFF00434C),
                  )
                ],
              ),

              const SizedBox(height: 20),

              // -------------- SEARCH BAR -----------------
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                height: 45,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey),
                    SizedBox(width: 10),
                    Text(
                      "Search",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    )
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // ---------------- CONTINUE WATCHING ----------------
              _sectionHeader("Continue Watching"),
              const SizedBox(height: 14),

              Column(
                children: controller.continueWatching.map((course) {
                  return GestureDetector(
                    onTap: () => Get.to(() => CourseDisplay(courseId: course.id)),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 18),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.network(
                              course.image,
                              width: 90,
                              height: 70,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  _imageError(width: 90, height: 70),
                            ),
                          ),
                          const SizedBox(width: 12),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  course.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFF00434C),
                                  ),
                                ),
                                Text(
                                  course.institute,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 20),

              // ---------------- CATEGORIES ----------------
              _sectionHeader("Categories", showSeeAll: true),
              const SizedBox(height: 12),

              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: controller.categories.map((cat) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: Colors.teal, width: 1.3),
                      color: Colors.teal.shade50,
                    ),
                    child: Text(
                      cat.name,
                      style: const TextStyle(
                        color: Color(0xFF00434C),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 30),

              // ---------------- SUGGESTIONS ----------------
              _sectionHeader("Suggestions for You", showSeeAll: true),
              const SizedBox(height: 16),

              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.suggestions.length,
                  itemBuilder: (_, index) {
                    final course = controller.suggestions[index];
                    return _courseCard(course);
                  },
                ),
              ),

              const SizedBox(height: 30),

              // ---------------- TOP COURSES ----------------
              _sectionHeader("Top Courses", showSeeAll: true),
              const SizedBox(height: 16),

              SizedBox(
                height: 260,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.topCourses.length,
                  itemBuilder: (_, index) {
                    final course = controller.topCourses[index];
                    return _courseCard(
                      course,
                      width: 200,
                      height: 140,
                    );
                  },
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        );
      }),
    );
  }

  // ---------- REUSABLE SECTION HEADER ----------
  Widget _sectionHeader(String text, {bool showSeeAll = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          text,
          style: const TextStyle(
            fontSize: 20,
            color: Color(0xFF00434C),
            fontWeight: FontWeight.bold,
          ),
        ),
        if (showSeeAll)
          const Text(
            "See All",
            style: TextStyle(
              fontSize: 14,
              color: Colors.teal,
              fontWeight: FontWeight.w700,
            ),
          )
      ],
    );
  }

  // ---------- COURSE CARD ----------
  Widget _courseCard(course, {double width = 160, double height = 120}) {
    return GestureDetector(
      onTap: () => Get.to(() => CourseDisplay(courseId: course.id)),
      child: Container(
        width: width,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                course.image,
                height: height,
                width: width,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    _imageError(width: width, height: height),
              ),
            ),
            const SizedBox(height: 8),

            Text(
              course.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Color(0xFF00434C),
              ),
            ),
            Text(
              course.institute,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                  fontSize: 12, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- ERROR IMAGE WIDGET ----------
  Widget _imageError({double width = 100, double height = 80}) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade300,
      child: const Icon(Icons.broken_image, color: Colors.grey),
    );
  }
}

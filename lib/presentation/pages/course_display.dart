import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/details_controller.dart';

class CourseDisplay extends StatelessWidget {
  final String courseId;

  const CourseDisplay({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    // Injectăm controlerul pentru acest curs
    final controller = Get.put(
      DetailsController(
        Get.find(), // getCourseDetails UseCase
        courseId,
      ),
      tag: courseId,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        // dacă nu există detalii → UI fallback
        if (controller.course == null) {
          return const Center(
            child: Text(
              "Course details not available.",
              style: TextStyle(fontSize: 18),
            ),
          );
        }

        final course = controller.course!;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ------------------ HEADER IMAGE ------------------
              Stack(
                children: [
                  Image.network(
                    course.thumbnail,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),

                  // Back Button
                  Positioned(
                    top: 40,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back),
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ),

                  // Bookmark Button
                  Positioned(
                    top: 40,
                    right: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.bookmark_border),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),

              // ------------------- DETAILS CONTENT -------------------
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // TITLE + PRICE
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            course.title,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00434C),
                            ),
                          ),
                        ),
                        Text(
                          "${course.price}\$",
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Text(
                      course.institute,
                      style: TextStyle(fontSize: 15, color: Colors.grey.shade800),
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        const Icon(Icons.people, size: 18, color: Colors.teal),
                        Text(
                          " ${course.enrolledStudents} enrolled",
                          style: TextStyle(
                              fontSize: 13, color: Colors.grey.shade700),
                        ),
                        const SizedBox(width: 12),
                        const Icon(Icons.star,
                            size: 18, color: Colors.amber),
                        Text(
                          " ${course.rating}",
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // ---------------- DESCRIPTION ----------------
                    const Text(
                      "Course Description",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00434C)),
                    ),
                    const SizedBox(height: 10),

                    Text(
                      course.description,
                      style: TextStyle(
                          fontSize: 14, color: Colors.grey.shade700),
                    ),

                    const SizedBox(height: 25),

                    // ---------------- SKILLS TAGS ---------------
                    const Text(
                      "Skills You Will Learn",
                      style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00434C)),
                    ),
                    const SizedBox(height: 12),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: course.skills
                          .map(
                            (skill) => Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.teal.shade50,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Text(
                            skill,
                            style: const TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      )
                          .toList(),
                    ),

                    const SizedBox(height: 40),

                    // ENROLL BUTTON
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "ENROLL NOW",
                          style: TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Center(
                      child: Text(
                        "Start your 7-day free trial",
                        style: TextStyle(
                            fontSize: 13, color: Colors.grey.shade700),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

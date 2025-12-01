import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/details_controller.dart';

class CourseDisplay extends StatelessWidget {
  final String courseId;

  const CourseDisplay({super.key, required this.courseId});

  @override
  Widget build(BuildContext context) {
    // Create controller with received courseId
    final DetailsController controller =
    Get.put(DetailsController(courseId), tag: courseId);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final course = controller.course!;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Header image + icons + play
              Stack(
                children: [
                  Image.network(
                    course.thumbnail,
                    height: 260,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 260,
                      color: Colors.grey.shade300,
                      child:
                      const Icon(Icons.broken_image, size: 40, color: Colors.grey),
                    ),
                  ),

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

                  Positioned.fill(
                    child: Center(
                      child: CircleAvatar(
                        radius: 35,
                        backgroundColor: Colors.white.withOpacity(0.85),
                        child: const Icon(Icons.play_arrow,
                            size: 40, color: Colors.teal),
                      ),
                    ),
                  ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ✅ Title & Price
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
                      style:
                      TextStyle(fontSize: 15, color: Colors.grey.shade800),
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
                        const Icon(Icons.star, size: 18, color: Colors.amber),
                        Text(
                          " ${course.rating}",
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    const Text(
                      "Course Details",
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

                    _infoItem(Icons.menu_book, "Lectures",
                        "${course.lectures}+ Lectures"),
                    _infoItem(
                        Icons.timer, "Learning Time", course.duration),
                    _infoItem(Icons.verified, "Certification",
                        course.certification),

                    const SizedBox(height: 25),

                    const Text(
                      "Skills",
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

                    const SizedBox(height: 35),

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

                    const SizedBox(height: 12),

                    Center(
                      child: Text(
                        "Start your 7-day free Trial",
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

  Widget _infoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.teal),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          Text(
            value,
            style: TextStyle(
                fontSize: 14, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}

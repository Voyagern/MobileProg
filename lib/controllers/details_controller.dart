import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/course_details.dart';

class DetailsController extends GetxController {
  final String courseId;

  DetailsController(this.courseId);

  var isLoading = true.obs;
  CourseDetails? course;

  @override
  void onInit() {
    loadCourseDetails();
    super.onInit();
  }

  Future<void> loadCourseDetails() async {
    try {
      // Load JSON file
      final jsonString = await rootBundle.loadString("assets/details.json");
      final data = json.decode(jsonString);

      // Extract list of courses
      final List list = data["courses"];

      // Find course by ID
      final result = list.firstWhere(
            (item) => item["id"] == courseId,
        orElse: () => null,
      );

      if (result != null) {
        course = CourseDetails.fromJson(result);
      } else {
        print("Course with id $courseId not found in details.json");
      }
    } catch (e) {
      print(" Error reading details.json: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

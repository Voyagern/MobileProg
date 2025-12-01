import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../models/course.dart';
import '../models/category.dart';

class HomeController extends GetxController {
  // Reactive state
  var isLoading = true.obs;

  var username = ''.obs;
  var notifications = 0.obs;

  var continueWatching = <Course>[].obs;
  var categories = <Category>[].obs;
  var suggestions = <Course>[].obs;
  var topCourses = <Course>[].obs;

  @override
  void onInit() {
    loadHomeData();
    super.onInit();
  }

  Future<void> loadHomeData() async {
    try {
      // Load JSON from assets
      final jsonString = await rootBundle.loadString('assets/home.json');
      final data = json.decode(jsonString);

      // User info
      username.value = data["user"]["name"];
      notifications.value = data["user"]["notifications"];

      // Continue Watching
      continueWatching.value = (data["continueWatching"] as List)
          .map((e) => Course.fromJson(e))
          .toList();

      // Categories
      categories.value = (data["categories"] as List)
          .map((e) => Category.fromJson(e))
          .toList();

      // Suggestions
      suggestions.value = (data["suggestions"] as List)
          .map((e) => Course.fromJson(e))
          .toList();

      // Top Courses
      topCourses.value = (data["topCourses"] as List)
          .map((e) => Course.fromJson(e))
          .toList();
    } catch (e) {
      print(" Error loading home.json: $e");
    } finally {
      isLoading.value = false;
    }
  }
}

import 'package:get/get.dart';
import '../../domain/usecases/get_feed.dart';
import '../../domain/entities/course.dart';
import '../../domain/entities/category.dart';

import '../../data/models/course_model.dart';
import '../../data/models/category_model.dart';

class HomeController extends GetxController {
  final GetFeed getFeed;

  HomeController(this.getFeed);

  var isLoading = true.obs;

  var username = "".obs;

  var continueWatching = <Course>[].obs;
  var categories = <Category>[].obs;
  var suggestions = <Course>[].obs;
  var topCourses = <Course>[].obs;

  @override
  void onInit() {
    load();
    super.onInit();
  }

  Future<void> load() async {
    try {
      final data = await getFeed.execute();

      username.value = data["user"]["name"];

      continueWatching.value = (data["continueWatching"] as List)
          .map((e) => CourseModel.fromJson(e))
          .toList();

      categories.value = (data["categories"] as List)
          .map((e) => CategoryModel.fromJson(e))
          .toList();

      suggestions.value = (data["suggestions"] as List)
          .map((e) => CourseModel.fromJson(e))
          .toList();

      topCourses.value = (data["topCourses"] as List)
          .map((e) => CourseModel.fromJson(e))
          .toList();
    } finally {
      isLoading.value = false;
    }
  }
}

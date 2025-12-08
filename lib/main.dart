import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'data/datasources/feed_api.dart';
import 'data/repositories/feed_repository_impl.dart';

import 'domain/usecases/get_feed.dart';
import 'domain/usecases/get_course_details.dart';

import 'presentation/controllers/home_controller.dart';
import 'presentation/pages/home_page.dart';

void main() {
  // DATA LAYER
  final api = FeedApi();
  final repo = FeedRepositoryImpl(api);

  // DOMAIN LAYER USECASES
  final getFeed = GetFeed(repo);
  final getCourseDetails = GetCourseDetails(repo);

  // REGISTRARE GETX
  Get.put(getFeed);
  Get.put(getCourseDetails);

  Get.put(HomeController(getFeed));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

import '../../domain/entities/course_details.dart';
import '../../domain/repositories/feed_repository.dart';

import '../datasources/feed_api.dart';
import '../models/course_details_model.dart';

class FeedRepositoryImpl implements FeedRepository {
  final FeedApi api;

  FeedRepositoryImpl(this.api);

  @override
  Future<Map<String, dynamic>> getFeedRaw() {
    return api.fetchFeed();
  }

  @override
  Future<CourseDetails> getCourseDetails(String id) async {
    final data = await api.fetchDetails(id);

    return CourseDetailsModel.fromJson(data["course"]);
  }
}

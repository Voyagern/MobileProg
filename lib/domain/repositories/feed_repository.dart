import '../entities/course.dart';
import '../entities/course_details.dart';

abstract class FeedRepository {
  Future<Map<String, dynamic>> getFeedRaw();
  Future<CourseDetails> getCourseDetails(String courseId);
}

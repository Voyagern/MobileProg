import '../entities/course_details.dart';
import '../repositories/feed_repository.dart';

class GetCourseDetails {
  final FeedRepository repository;
  GetCourseDetails(this.repository);

  Future<CourseDetails> execute(String id) {
    return repository.getCourseDetails(id);
  }
}

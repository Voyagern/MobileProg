import 'package:get/get.dart';
import '../../domain/usecases/get_course_details.dart';
import '../../domain/entities/course_details.dart';

class DetailsController extends GetxController {
  final GetCourseDetails getCourseDetails;
  final String id;

  DetailsController(this.getCourseDetails, this.id);

  var isLoading = true.obs;

  CourseDetails? course;

  @override
  void onInit() {
    load();
    super.onInit();
  }

  Future<void> load() async {
    try {
      course = await getCourseDetails.execute(id);
    } finally {
      isLoading.value = false;
    }
  }
}

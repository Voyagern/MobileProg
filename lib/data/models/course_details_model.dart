import '../../domain/entities/course_details.dart';

class CourseDetailsModel extends CourseDetails {
  CourseDetailsModel({
    required super.id,
    required super.title,
    required super.institute,
    required super.price,
    required super.currency,
    required super.enrolledStudents,
    required super.rating,
    required super.lectures,
    required super.duration,
    required super.certification,
    required super.thumbnail,
    required super.previewVideo,
    required super.description,
    required super.skills,
    required super.courseDetails,
    required super.instructor,
    required super.lessons,
    required super.relatedCourses,
  });

  factory CourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return CourseDetailsModel(
      id: json["id"],
      title: json["title"],
      institute: json["institute"],
      price: json["price"],
      currency: json["currency"],
      enrolledStudents: json["enrolledStudents"],
      rating: (json["rating"] as num).toDouble(),
      lectures: json["lectures"],
      duration: json["duration"],
      certification: json["certification"],
      thumbnail: json["thumbnail"],
      previewVideo: json["previewVideo"],
      description: json["description"],
      skills: List<String>.from(json["skills"]),
      courseDetails: json["courseDetails"],
      instructor: json["instructor"],
      lessons: List<Map<String, dynamic>>.from(json["lessons"]),
      relatedCourses: List<Map<String, dynamic>>.from(json["relatedCourses"]),
    );
  }
}

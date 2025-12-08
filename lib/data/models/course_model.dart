import '../../domain/entities/course.dart';

class CourseModel extends Course {
  CourseModel({
    required super.id,
    required super.title,
    required super.institute,
    required super.rating,
    required super.image,
  });

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json["id"],
      title: json["title"],
      institute: json["institute"],
      rating: (json["rating"] as num).toDouble(),
      image: json["image"],
    );
  }
}

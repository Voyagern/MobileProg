class CourseDetails {
  final String id;
  final String title;
  final String institute;
  final double price;
  final int enrolledStudents;
  final double rating;
  final int lectures;
  final String duration;
  final String certification;
  final String thumbnail;
  final String previewVideo;
  final String description;
  final List<String> skills;

  CourseDetails({
    required this.id,
    required this.title,
    required this.institute,
    required this.price,
    required this.enrolledStudents,
    required this.rating,
    required this.lectures,
    required this.duration,
    required this.certification,
    required this.thumbnail,
    required this.previewVideo,
    required this.description,
    required this.skills,
  });

  factory CourseDetails.fromJson(Map<String, dynamic> json) {
    return CourseDetails(
      id: json["id"],
      title: json["title"],
      institute: json["institute"],
      price: json["price"].toDouble(),
      enrolledStudents: json["enrolledStudents"],
      rating: json["rating"].toDouble(),
      lectures: json["lectures"],
      duration: json["duration"],
      certification: json["certification"],
      thumbnail: json["thumbnail"],
      previewVideo: json["previewVideo"],
      description: json["description"],
      skills: List<String>.from(json["skills"]),
    );
  }
}

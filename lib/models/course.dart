class Course {
  final String id;
  final String title;
  final String institute;
  final double rating;
  final String image;
  final int? progress; // doar pentru continueWatching
  final double? price; // doar pentru recommendedCourses

  Course({
    required this.id,
    required this.title,
    required this.institute,
    required this.rating,
    required this.image,
    this.progress,
    this.price,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'],
      title: json['title'],
      institute: json['institute'],
      rating: json['rating'].toDouble(),
      image: json['image'],
      progress: json['progress'],
      price: json['price']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'institute': institute,
      'rating': rating,
      'image': image,
      'progress': progress,
      'price': price,
    };
  }
}

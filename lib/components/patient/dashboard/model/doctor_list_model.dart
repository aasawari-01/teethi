class Doctor {
  final String id;
  final String name;
  final String qualification;
  final String imageUrl;
  final double consultationFee;
  final String specialization;
  final String experience;
  final double rating;

  Doctor({
    required this.id,
    required this.name,
    required this.qualification,
    required this.imageUrl,
    required this.consultationFee,
    required this.specialization,
    required this.experience,
    required this.rating,
  });

  // Convert Doctor instance to Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'qualification': qualification,
      'imageUrl': imageUrl,
      'consultationFee': consultationFee,
      'specialization': specialization,
      'experience': experience,
      'rating': rating,
    };
  }

  // Create Doctor instance from Map
  factory Doctor.fromJson(Map<String, dynamic> json) {
    return Doctor(
      id: json['id'],
      name: json['name'],
      qualification: json['qualification'],
      imageUrl: json['imageUrl'],
      consultationFee: json['consultationFee'],
      specialization: json['specialization'],
      experience: json['experience'],
      rating: json['rating'],
    );
  }
}
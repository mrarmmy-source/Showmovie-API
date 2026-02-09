class Show {
  final int id;
  final String name;
  final String summary;
  final ShowImage? image;

  Show({
    required this.id,
    required this.name,
    required this.summary,
    this.image,
  });

  factory Show.fromJson(Map<String, dynamic> json) {
    return Show(
      id: json['id'] ?? 0,
      name: json['name'] ?? 'No Name',
      summary: json['summary'] ?? 'No Summary Available',
      image: json['image'] != null ? ShowImage.fromJson(json['image']) : null,
    );
  }
}

class ShowImage {
  final String medium;
  final String original;

  ShowImage({required this.medium, required this.original});

  factory ShowImage.fromJson(Map<String, dynamic> json) {
    return ShowImage(
      medium: json['medium'] ?? '',
      original: json['original'] ?? '',
    );
  }
}

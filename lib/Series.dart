class Series {
  final String title;
  final String imageUrl;
  final String description;

  Series({
    required this.title,
    required this.imageUrl,
    required this.description,
  });

  factory Series.fromJson(Map<String, dynamic> json) {
    return Series(
      title: json['title'] ?? 'Unknown Title',
      imageUrl: json['image'] ?? '',
      description: json['description'] ?? 'No description available',
    );
  }
}

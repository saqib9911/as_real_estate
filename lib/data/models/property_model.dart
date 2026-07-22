class PropertyModel {
  final String id;
  final String title;
  final String location;
  final double priceInPKR;
  final int bedrooms;
  final int bathrooms;
  final String imageUrl;
  final bool isFeatured;

  PropertyModel({
    required this.id,
    required this.title,
    required this.location,
    required this.priceInPKR,
    required this.bedrooms,
    required this.bathrooms,
    required this.imageUrl,
    this.isFeatured = false,
  });

  factory PropertyModel.fromJson(Map<String, dynamic> json) {
    return PropertyModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      location: json['location'] ?? '',
      priceInPKR: (json['priceInPKR'] ?? 0).toDouble(),
      bedrooms: json['bedrooms'] ?? 0,
      bathrooms: json['bathrooms'] ?? 0,
      imageUrl: json['imageUrl'] ?? '',
      isFeatured: json['isFeatured'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'location': location,
      'priceInPKR': priceInPKR,
      'bedrooms': bedrooms,
      'bathrooms': bathrooms,
      'imageUrl': imageUrl,
      'isFeatured': isFeatured,
    };
  }
}
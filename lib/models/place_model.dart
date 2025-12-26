class Place {
  final int id;
  final String name;
  final String imageUrl;
  final String location;
  final bool isFavorite;

  Place({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.location,
    required this.isFavorite,
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      location: json['location'],
      isFavorite: json['isFavorite'],
    );
  }
}

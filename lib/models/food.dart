class Food {
  final String id;
  final String name;
  final double price;
  final String description;
  final double latitude;
  final double longitude;

  Food({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.latitude,
    required this.longitude,
  });

  factory Food.fromJson(Map<String, dynamic> json) {
    return Food(
      id: json['id'],
      name: json['name'],
      price: json['price'],
      description: json['description'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}

class Room {
  final int id;
  final String number;
  final String name;
  final String? description;
  final double pricePerNight;
  final bool isAvailable;
  final List<String> images;
  final RoomType roomType;
  final List<Amenity> amenities;
  final DateTime createdAt;

  Room({
    required this.id,
    required this.number,
    required this.name,
    this.description,
    required this.pricePerNight,
    required this.isAvailable,
    required this.images,
    required this.roomType,
    required this.amenities,
    required this.createdAt,
  });

  // Helper pour obtenir la première image
  String get primaryImage => images.isNotEmpty 
      ? images.first 
      : 'https://via.placeholder.com/400x300?text=No+Image';
}

class RoomType {
  final int id;
  final String type;
  final String name;
  final int capacity;

  RoomType({
    required this.id,
    required this.type,
    required this.name,
    required this.capacity,
  });
}

class Amenity {
  final int id;
  final String name;
  final String? icon;
  final String? description;

  Amenity({
    required this.id,
    required this.name,
    this.icon,
    this.description,
  });
}
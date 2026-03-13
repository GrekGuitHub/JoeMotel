import '../../domain/entities/room_entity.dart';

class RoomModel extends Room {
  RoomModel({
    required super.id,
    required super.number,
    required super.name,
    super.description,
    required super.pricePerNight,
    required super.isAvailable,
    required super.images,
    required super.roomType,
    required super.amenities,
    required super.createdAt,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as int,
      number: json['number'] as String,
      name: json['name'] as String,
      description: json['description'] as String?,
      pricePerNight: (json['price_per_night'] as num).toDouble(),
      isAvailable: json['is_available'] as bool,
      images: (json['images'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          [],
      roomType: RoomTypeModel.fromJson(json['room_type'] as Map<String, dynamic>),
      amenities: (json['amenities'] as List<dynamic>?)
              ?.map((e) => AmenityModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  Room toEntity() {
    return Room(
      id: id,
      number: number,
      name: name,
      description: description,
      pricePerNight: pricePerNight,
      isAvailable: isAvailable,
      images: images,
      roomType: roomType,
      amenities: amenities,
      createdAt: createdAt,
    );
  }
}

class RoomTypeModel extends RoomType {
  RoomTypeModel({
    required super.id,
    required super.type,
    required super.name,
    required super.capacity,
  });

  factory RoomTypeModel.fromJson(Map<String, dynamic> json) {
    // ✅ CORRECTION : Gestion correcte du champ 'type'
    String typeValue;
    if (json['type'] is Map) {
      // Si c'est un objet {value: "double", label: "Chambre Double"}
      typeValue = json['type']['value'] as String;
    } else if (json['type'] is String) {
      // Si c'est directement une string
      typeValue = json['type'] as String;
    } else {
      // Fallback
      typeValue = 'unknown';
    }

    return RoomTypeModel(
      id: json['id'] as int,
      type: typeValue,
      name: json['name'] as String,
      capacity: json['capacity'] as int,
    );
  }
}

class AmenityModel extends Amenity {
  AmenityModel({
    required super.id,
    required super.name,
    super.icon,
    super.description,
  });

  factory AmenityModel.fromJson(Map<String, dynamic> json) {
    return AmenityModel(
      id: json['id'] as int,
      name: json['name'] as String,
      icon: json['icon'] as String?,
      description: json['description'] as String?,
    );
  }
}
import '../../domain/entities/booking_entity.dart';

class BookingModel extends Booking {
  BookingModel({
    required super.id,
    required super.bookingCode,
    required super.userId,
    required super.roomId,
    required super.checkIn,
    required super.checkOut,
    required super.numberOfNights,
    required super.totalPrice,
    required super.amountPaid,
    required super.remainingAmount,
    required super.status,
    super.notes,
    required super.createdAt,
    super.updatedAt,
    super.user,
    super.room,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as int,
      bookingCode: json['code'] as String? ?? json['booking_code'] as String, // ✅ Gère les deux noms
      userId: json['user_id'] as int? ?? 0, // ✅ Peut être absent
      roomId: json['room_id'] as int? ?? json['room']?['id'] as int, // ✅ Peut venir de la relation
      checkIn: DateTime.parse(json['check_in'] as String),
      checkOut: DateTime.parse(json['check_out'] as String),
      numberOfNights: json['nights'] as int? ?? json['number_of_nights'] as int, // ✅ Gère les deux noms
      totalPrice: (json['total_amount'] as num? ?? json['total_price'] as num).toDouble(), // ✅ Gère les deux noms
      amountPaid: (json['amount_paid'] as num).toDouble(),
      remainingAmount: (json['amount_remaining'] as num? ?? json['remaining_amount'] as num).toDouble(), // ✅ Gère les deux noms
      status: _statusFromString(json['status'] is Map ? json['status']['value'] as String : json['status'] as String), // ✅ Gère objet et string
      notes: json['special_requests'] as String? ?? json['notes'] as String?, // ✅ Nullable
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      user: json['user'] != null
          ? BookingUserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      room: json['room'] != null
          ? BookingRoomModel.fromJson(json['room'] as Map<String, dynamic>)
          : null,
    );
  }

  static BookingStatus _statusFromString(String status) {
    switch (status) {
      case 'pending':
        return BookingStatus.pending;
      case 'partially_paid':
        return BookingStatus.partiallyPaid;
      case 'fully_paid':
        return BookingStatus.fullyPaid;
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'checked_in':
        return BookingStatus.checkedIn;
      case 'checked_out':
        return BookingStatus.checkedOut;
      case 'cancelled':
        return BookingStatus.cancelled;
      case 'completed':
        return BookingStatus.completed;
      default:
        return BookingStatus.pending;
    }
  }

  Booking toEntity() {
    return Booking(
      id: id,
      bookingCode: bookingCode,
      userId: userId,
      roomId: roomId,
      checkIn: checkIn,
      checkOut: checkOut,
      numberOfNights: numberOfNights,
      totalPrice: totalPrice,
      amountPaid: amountPaid,
      remainingAmount: remainingAmount,
      status: status,
      notes: notes,
      createdAt: createdAt,
      updatedAt: updatedAt,
      user: user,
      room: room,
    );
  }
}

class BookingUserModel extends BookingUser {
  BookingUserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.phone,
  });

  factory BookingUserModel.fromJson(Map<String, dynamic> json) {
    return BookingUserModel(
      id: json['id'] as int,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );
  }
}

class BookingRoomModel extends BookingRoom {
  BookingRoomModel({
    required super.id,
    required super.number,
    required super.name,
    required super.roomTypeName,
    super.firstImage,
  });

  factory BookingRoomModel.fromJson(Map<String, dynamic> json) {
    // ✅ Gestion du type de chambre (peut être un objet ou une string)
    String roomTypeName;
    if (json['type'] is Map) {
      roomTypeName = json['type']['label'] as String;
    } else if (json['room_type'] is Map) {
      roomTypeName = json['room_type']['name'] as String? ?? 
                     json['room_type']['label'] as String? ?? 'Chambre';
    } else if (json['room_type_name'] is String) {
      roomTypeName = json['room_type_name'] as String;
    } else {
      roomTypeName = 'Chambre';
    }

    return BookingRoomModel(
      id: json['id'] as int,
      number: json['number'] as String,
      name: json['name'] as String,
      roomTypeName: roomTypeName,
      firstImage: json['first_image'] as String?,
    );
  }
}
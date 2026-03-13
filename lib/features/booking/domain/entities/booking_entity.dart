class Booking {
  final int id;
  final String bookingCode;
  final int userId;
  final int roomId;
  final DateTime checkIn;
  final DateTime checkOut;
  final int numberOfNights;
  final double totalPrice;
  final double amountPaid;
  final double remainingAmount;
  final BookingStatus status;
  final String? notes;
  final DateTime createdAt;
  final DateTime? updatedAt;
  
  // Relations
  final BookingUser? user;
  final BookingRoom? room;

  Booking({
    required this.id,
    required this.bookingCode,
    required this.userId,
    required this.roomId,
    required this.checkIn,
    required this.checkOut,
    required this.numberOfNights,
    required this.totalPrice,
    required this.amountPaid,
    required this.remainingAmount,
    required this.status,
    this.notes,
    required this.createdAt,
    this.updatedAt,
    this.user,
    this.room,
  });

  // Helper pour calculer le pourcentage payé
  double get paymentPercentage => 
      totalPrice > 0 ? (amountPaid / totalPrice * 100) : 0;

  // Helper pour vérifier si totalement payé
  bool get isFullyPaid => remainingAmount <= 0;

  // Helper pour vérifier si en attente
  bool get isPending => status == BookingStatus.pending;

  // Helper pour vérifier si confirmée
  bool get isConfirmed => status == BookingStatus.confirmed;

  // Helper pour vérifier si annulée
  bool get isCancelled => status == BookingStatus.cancelled;
}

// Statuts de réservation
enum BookingStatus {
  pending,
  partiallyPaid,
  fullyPaid,
  confirmed,
  checkedIn,
  checkedOut,
  cancelled,
  completed;

  String get label {
    switch (this) {
      case BookingStatus.pending:
        return 'En attente';
      case BookingStatus.partiallyPaid:
        return 'Partiellement payée';
      case BookingStatus.fullyPaid:
        return 'Totalement payée';
      case BookingStatus.confirmed:
        return 'Confirmée';
      case BookingStatus.checkedIn:
        return 'Check-in effectué';
      case BookingStatus.checkedOut:
        return 'Check-out effectué';
      case BookingStatus.cancelled:
        return 'Annulée';
      case BookingStatus.completed:
        return 'Terminée';
    }
  }
}

// User simplifié pour la relation
class BookingUser {
  final int id;
  final String fullName;
  final String email;
  final String phone;

  BookingUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
  });
}

// Room simplifié pour la relation
class BookingRoom {
  final int id;
  final String number;
  final String name;
  final String roomTypeName;
  final String? firstImage;

  BookingRoom({
    required this.id,
    required this.number,
    required this.name,
    required this.roomTypeName,
    this.firstImage,
  });
}
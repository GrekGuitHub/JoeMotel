class CreateBookingRequest {
  final int roomId;
  final String checkIn;
  final String checkOut;
  final String? notes;

  CreateBookingRequest({
    required this.roomId,
    required this.checkIn,
    required this.checkOut,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'room_id': roomId,
      'check_in': checkIn,
      'check_out': checkOut,
      if (notes != null && notes!.isNotEmpty) 'notes': notes,
    };
  }
}
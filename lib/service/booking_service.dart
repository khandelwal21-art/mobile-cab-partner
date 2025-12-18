//
// import '../model/booking.dart';
//
// class BookingService {
//   // Static list to act as an in-memory database
//   static final List<Booking> _bookings = [
//
//
//   static List<Booking> getBookings() {
//     return _bookings;
//   }
//
//   static void addBooking(Booking booking) {
//     _bookings.add(booking);
//   }
//
//   static Booking? getBookingById(String id) {
//     try {
//       return _bookings.firstWhere((booking) => booking.id == id);
//     } catch (e) {
//       return null;
//     }
//   }
//
//   static void acceptBooking({
//     required String bookingId,
//     required String vehicleOwnerName,
//     required String vehicleOwnerPhone,
//     required String vehicleDetails,
//   }) {
//     final booking = getBookingById(bookingId);
//     if (booking != null) {
//       booking.status = 'Accepted';
//       booking.vehicleOwnerName = vehicleOwnerName;
//       booking.vehicleOwnerPhone = vehicleOwnerPhone;
//       booking.vehicleDetails = vehicleDetails;
//     }
//   }
// }

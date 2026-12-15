/*bool canBookSeat({
  required bool registrationStatus,
  required bool availabilityStatus,
  required int availableSeatCount,
}) {
  if (registrationStatus && availabilityStatus && availableSeatCount > 0) {
    return true;
  } else {
    return false;
  }
}

void main() {
  bool bookingStatus = canBookSeat(
    registrationStatus: true,
    availabilityStatus: true,
    availableSeatCount: 10,
  );
  print('Booking Status: $bookingStatus');
  if (bookingStatus) {
    print('Booking Successful!');
  } else {
    print('Booking Failed!');
  }
}
*/
/*void displayRouteDetails({
  required String routeName,
  required String startingPoint,
  required String destination,
  required int totalStops,
  required double totalDistance,
}) {
  print('Route Name: $routeName');
  print('Starting Point: $startingPoint');
  print('Destination: $destination');
  print('Total Stops: $totalStops');
  print('Total Distance: $totalDistance km');
}

void main() {
  displayRouteDetails(
    routeName: 'Vijayawada to Guntur',
    startingPoint: 'Vijayawada',
    destination: 'Guntur',
    totalStops: 5,
    totalDistance: 35.5,
  );
}
*/

void main() {
  int availableSeats = calculateAvailableSeats(40, 25);
  print('Available Seats: $availableSeats');
  bool bookingStatus = canBookSeat(
    registrationStatus: true,
    availabilityStatus: true,
    availableSeatCount: availableSeats,
  );
  print('Booking Eligibility: $bookingStatus');
  displayPassengerDetails(
    employeeId: 1001,
    employeeName: 'Meenakshi',
    phoneNumber: '9876543210',
  );
  displayBusDetails(
    busName: 'Trekso Express',
    busNumber: 'AP16AB1234',
    totalSeats: 40,
  );
  double totalAmount = calculateBookingAmount(25.50, 3);
  print('Total Booking Amount: Rs. $totalAmount');
}

int calculateAvailableSeats(int totalSeats, int bookedSeats) {
  return totalSeats - bookedSeats;
}

bool canBookSeat({
  required bool registrationStatus,
  required bool availabilityStatus,
  required int availableSeatCount,
}) {
  return registrationStatus && availabilityStatus && availableSeatCount > 0;
}

void displayPassengerDetails({
  required int employeeId,
  required String employeeName,
  required String phoneNumber,
}) {
  print('Employee ID: $employeeId');
  print('Employee Name: $employeeName');
  print('Phone Number: $phoneNumber');
}

void displayBusDetails({
  required String busName,
  required String busNumber,
  required int totalSeats,
}) {
  print('Bus Name: $busName');
  print('Bus Number: $busNumber');
  print('Total Seats: $totalSeats');
}

double calculateBookingAmount(double ticketPrice, int quantity) {
  return ticketPrice * quantity;
}

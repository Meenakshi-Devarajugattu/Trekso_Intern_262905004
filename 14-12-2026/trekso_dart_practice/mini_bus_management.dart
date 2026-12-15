import 'dart:async';

const int busId = 101;
const String busNumber = 'AP16AB1234';
const int totalSeats = 40;
String? driverName = 'Ramesh';
String? driverContact;
const int routeId = 501;
const String startingPoint = 'Vijayawada';
const String destination = 'Guntur';
List<String> stops = ['Vijayawada', 'Gannavaram', 'Hanuman Junction', 'Guntur'];
Set<String> routes = {
  'Vijayawada to Guntur',
  'Vijayawada to Eluru',
  'Vijayawada to Tenali',
};
Map<String, dynamic> busDetails = {
  'Bus ID': busId,
  'Bus Number': busNumber,
  'Total Seats': totalSeats,
};
Set<int> bookedSeats = {2, 4, 6, 8, 10};
void displayBusInformation() {
  busDetails.forEach((key, value) {
    print('$key: $value');
  });
}

void displayRouteInformation() {
  print('Route ID: $routeId');
  print('Starting Point: $startingPoint');
  print('Destination: $destination');
  print('Complete Route: ${stops.join(' -> ')}');
  print('Available Routes:');
  for (String route in routes) {
    print(route);
  }
}

void displayDriverInformation() {
  print('Driver Name: ${driverName ?? 'Driver Not Assigned'}');
  print('Driver Contact: ${driverContact ?? 'Contact Not Available'}');
  print(
    'Assignment Status: '
    '${driverName != null ? 'Assigned' : 'Not Assigned'}',
  );
}

int calculateAvailableSeats() {
  return totalSeats - bookedSeats.length;
}

void displaySeatInformation() {
  print('Total Seats: $totalSeats');
  print('Booked Seats: ${bookedSeats.length}');
  print('Available Seats: ${calculateAvailableSeats()}');
  print('Booked Seat Numbers: $bookedSeats');
}

bool bookSeat(int seatNumber) {
  if (driverName == null) {
    print('Booking Failed: No driver assigned.');
    return false;
  }
  if (seatNumber < 1 || seatNumber > totalSeats) {
    print('Booking Failed: Invalid seat number.');
    return false;
  }
  if (bookedSeats.contains(seatNumber)) {
    print('Booking Failed: Seat $seatNumber is already booked.');
    return false;
  }
  if (calculateAvailableSeats() <= 0) {
    print('Booking Failed: No seats available.');
    return false;
  }
  bookedSeats.add(seatNumber);
  print('Booking Successful! Seat $seatNumber is booked.');
  return true;
}

Future<Map<String, dynamic>> fetchRouteInformation() async {
  await Future.delayed(const Duration(seconds: 2));
  return {
    'Route': '$startingPoint to $destination',
    'Distance': 35.5,
    'Status': 'Active',
  };
}

Future<void> main() async {
  print(' TREKSO BUS ROUTE & SEAT MANAGEMENT');
  displayBusInformation();
  displayRouteInformation();
  displayDriverInformation();
  displaySeatInformation();
  bookSeat(12);
  displaySeatInformation();
  bookSeat(12);
  print('Loading route information...');
  try {
    Map<String, dynamic> routeInfo = await fetchRouteInformation();
    print('Route information loaded successfully!');
    routeInfo.forEach((key, value) {
      print('$key: $value');
    });
  } catch (error) {
    print('Error loading route information: $error');
  }
  displaySeatInformation();
  print('\nApplication completed successfully!');
}

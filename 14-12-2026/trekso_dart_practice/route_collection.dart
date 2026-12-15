/*void main() {
  List<String> busStops = [
    'Vijayawada',
    'Gannavaram',
    'Hanuman Junction',
    'Eluru',
    'Guntur',
  ];

  print('Bus Route Stops:');

  for (String stop in busStops) {
    print(stop);
  }

  busStops.add('Tenali');

  print('Updated Route Stops: $busStops');
}
*/
/*
void main() {
  Set<String> routes = {
    'Vijayawada to Guntur',
    'Vijayawada to Eluru',
    'Vijayawada to Guntur',
    'Vijayawada to Tenali',
  };
  for (String route in routes) {
    print(route);
  }
  bool isAdded = routes.add('Vijayawada to Guntur');
  print('Was duplicate route added? $isAdded');
  for (String route in routes) {
    print(route);
  }
  print('Total Unique Routes: ${routes.length}');
}
*/
/*
void main() {
  Map<String, dynamic> busDetails = {
    'busId': 101,
    'busNumber': 'AP16AB1234',
    'driverName': 'Ramesh',
    'routeName': 'Vijayawada to Guntur',
    'totalSeats': 40,
    'availableSeats': 15,
  };
  print('Bus Details:');
  print(busDetails);
  print('Driver Name: ${busDetails['driverName']}');
  print('Available Seats: ${busDetails['availableSeats']}');
  busDetails['availableSeats'] = 14;
  print('Updated Bus Details: $busDetails');
}
*/

void main() {
  List<int> seats = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  List<int> bookedSeats = [2, 4, 6];
  print('===== ALL BUS SEATS =====');
  print(seats);
  print('===== BOOKED SEATS =====');
  for (int seat in seats) {
    if (bookedSeats.contains(seat)) {
      print('Seat $seat: Booked');
    }
  }
  print('===== AVAILABLE SEATS =====');
  for (int seat in seats) {
    if (!bookedSeats.contains(seat)) {
      print('Seat $seat: Available');
    }
  }
  int availableSeatCount = seats.length - bookedSeats.length;
  print('Remaining Available Seats: $availableSeatCount');
  int newBooking = 8;
  print('===== BOOKING A SEAT =====');
  if (seats.contains(newBooking) && !bookedSeats.contains(newBooking)) {
    bookedSeats.add(newBooking);
    print('Seat $newBooking booked successfully!');
  } else {
    print('Seat $newBooking is not available.');
  }
  print('===== UPDATED SEAT STATUS =====');
  for (int seat in seats) {
    if (bookedSeats.contains(seat)) {
      print('Seat $seat: Booked');
    } else {
      print('Seat $seat: Available');
    }
  }
  availableSeatCount = seats.length - bookedSeats.length;
  print('Updated Available Seats: $availableSeatCount');
}

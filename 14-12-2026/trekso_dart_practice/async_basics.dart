/*Future<String> fetchRouteDetails() async {
  await Future.delayed(Duration(seconds: 2));

  return 'Vijayawada to Guntur';
}

void main() async {
  print('Loading Route Information...');

  String route = await fetchRouteDetails();

  print('Route Loaded: $route');
}
*/
/*
Future<int> fetchAvailableSeats() async {
  await Future.delayed(Duration(seconds: 2));
  return 15;
}

void main() async {
  print('Fetching available seats...');
  int availableSeats = await fetchAvailableSeats();
  print('Available Seats: $availableSeats');
  print('Seat information loaded successfully!');
}
*/

Future<String> fetchTripInformation() async {
  try {
    print('Fetching trip information...');
    await Future.delayed(Duration(seconds: 2));
    throw Exception('Unable to connect to the server');
  } catch (error) {
    print('Error: Failed to fetch trip information.');
    print('Reason: $error');
    return 'Trip information unavailable';
  }
}

void main() async {
  String tripInfo = await fetchTripInformation();
  print('Trip Status: $tripInfo');
  print('Application continues running...');
}

void main() {
  String tripStatus = 'Scheduled';
  switch (tripStatus) {
    case 'Scheduled':
      print('The trip is scheduled.');
      break;

    case 'Boarding':
      print('Passengers are boarding the bus.');
      break;

    case 'In Progress':
      print('The bus is currently travelling.');
      break;

    case 'Completed':
      print('The trip has been completed.');
      break;

    case 'Cancelled':
      print('The trip has been cancelled.');
      break;

    default:
      print('Invalid trip status.');
  }
}

void main() {
  int totalSeats = 40;
  int bookedSeats = 32;

  int availableSeats = totalSeats - bookedSeats;

  print('Total Seats: $totalSeats');
  print('Booked Seats: $bookedSeats');
  print('Available Seats: $availableSeats');

  if (availableSeats > 0) {
    print('Seats are available for booking.');
  } else {
    print('Sorry! No seats available.');
  }
}

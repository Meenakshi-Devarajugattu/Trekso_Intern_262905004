void main() {
  bool isEmployeeRegistered = true;
  bool isTripActive = true;
  int availableSeats = 8;
  if (isEmployeeRegistered && isTripActive && availableSeats > 0) {
    print('Booking Successful!');
    print('Employee is eligible to book a seat.');
  } else {
    print('Booking Failed!');
    print('Employee is not eligible to book.');
  }
}

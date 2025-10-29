class Customer {
  String name;
  int points = 0;

  Customer(this.name);

  void addPoints(int p) {
    points += p;
  }

  void showInfo() {
    print('Pelanggan: $name | Poin: $points');
  }
}

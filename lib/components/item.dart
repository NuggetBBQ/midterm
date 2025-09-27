class Friend {
  final String name;
  final String id;
  Friend ({required this.name, required this.id});
}

class Food {
  final String name;
  final double price;
  final List<String> FriendId;
  Food ({required this.name, required this.price,required this.FriendId});
  double get pricePerPerson => FriendId.isEmpty ? 0.0 : price / FriendId.length;
}

class BillSummary {
  final Map<String, double> cost; 
  final double total;

  BillSummary({required this.cost, required this.total});
}
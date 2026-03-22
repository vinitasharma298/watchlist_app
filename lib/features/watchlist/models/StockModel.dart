class Stock {
  final String id;
  final String name;
  final String exch;
  final double price;
  final double change;

  const Stock({
    required this.id,
    required this.name,
    required this.exch,
    required this.price,
    required this.change,
  });

  Stock copyWith({
    String? id,
    String? name,
    String? exch,
    double? price,
    double? change,
  }) {
    return Stock(
      id: id ?? this.id,
      name: name ?? this.name,
      exch: name ?? this.exch,
      price: price ?? this.price,
      change: change ?? this.change,
    );
  }
}
class Plan {
  final String name;
  final String price;
  final String perMonth;
  final String sixMonthPrice;
  final String sixMonthPer;
  final String save;
  final bool popular;
  final String? badge;
  final List<String> features;

  Plan({
    required this.name,
    required this.price,
    required this.perMonth,
    required this.sixMonthPrice,
    required this.sixMonthPer,
    required this.save,
    required this.popular,
    this.badge,
    required this.features,
  });
}

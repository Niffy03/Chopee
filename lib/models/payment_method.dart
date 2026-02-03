class PaymentMethod {
  final String id;
  final String name;
  final String icon; // asset or network
  final bool isCard;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.icon,
    this.isCard = false,
  });
}

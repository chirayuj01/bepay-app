/// Account model for wallet information
class Account {
  final String id;
  final String name;
  final double balance;
  final String currency;
  final String type;
  final bool isVisible;

  Account({
    required this.id,
    required this.name,
    required this.balance,
    required this.currency,
    required this.type,
    this.isVisible = true,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      balance: (json['balance'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'USD',
      type: json['type'] ?? 'wallet',
      isVisible: json['isVisible'] ?? true,
    );
  }
}

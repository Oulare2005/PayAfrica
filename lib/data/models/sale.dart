class Sale {
  final String id;
  final String merchantId;
  final int amount;
  final String? customer;
  final String status; // pending|paid|failed
  final DateTime createdAt;
  final bool synced;

  Sale({
    required this.id,
    required this.merchantId,
    required this.amount,
    required this.customer,
    required this.status,
    required this.createdAt,
    required this.synced,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'merchant_id': merchantId,
    'amount': amount,
    'customer': customer,
    'status': status,
    'created_at': createdAt.toIso8601String(),
    'synced': synced ? 1 : 0,
  };

  factory Sale.fromMap(Map<String, dynamic> m) => Sale(
    id: m['id'] as String,
    merchantId: m['merchant_id'] as String,
    amount: m['amount'] as int,
    customer: m['customer'] as String?,
    status: m['status'] as String,
    createdAt: DateTime.parse(m['created_at'] as String),
    synced: (m['synced'] as int) == 1,
  );
}

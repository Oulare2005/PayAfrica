class Payment {
  final String saleId;
  final int amount;
  final String currency;

  Payment({required this.saleId, required this.amount, this.currency = 'GNF'});

  Map<String, dynamic> toJson() => {
    'saleId': saleId,
    'amount': amount,
    'currency': currency,
  };
}

import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrPaymentPage extends StatelessWidget {
  final String saleId;
  final int amount;
  const QrPaymentPage({super.key, required this.saleId, required this.amount});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final params = {'saleId': saleId, 'amount': amount.toString(), 'currency': 'GNF'};
    final data = Uri(queryParameters: params).query;

    return Scaffold(
      appBar: AppBar(title: const Text('Payer par QR')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Montant', style: TextStyle(color: scheme.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    Text('$amount GNF', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 18),
                    QrImageView(data: data, size: 220),
                    const SizedBox(height: 12),
                    Text('ID vente: $saleId', style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12)),
                    const SizedBox(height: 8),
                    Text('Scanne le code pour payer', style: TextStyle(color: scheme.onSurfaceVariant)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

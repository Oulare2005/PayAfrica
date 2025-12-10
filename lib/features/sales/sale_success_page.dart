import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class SaleSuccessPage extends StatefulWidget {
  final int amount;
  final String saleId;
  const SaleSuccessPage({super.key, required this.amount, required this.saleId});

  @override
  State<SaleSuccessPage> createState() => _SaleSuccessPageState();
}

class _SaleSuccessPageState extends State<SaleSuccessPage> {
  late final ConfettiController _c;
  @override
  void initState() {
    super.initState();
    _c = ConfettiController(duration: const Duration(seconds: 2))..play();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Paiement réussi')),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified_rounded, size: 56, color: scheme.primary),
                      const SizedBox(height: 12),
                      Text('Paiement confirmé', style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text('Montant : ${widget.amount} GNF', style: const TextStyle(fontSize: 16)),
                      const SizedBox(height: 6),
                      Text('ID vente : ${widget.saleId}', style: TextStyle(color: scheme.onSurfaceVariant)),
                      const SizedBox(height: 18),
                      ElevatedButton.icon(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(Icons.arrow_back),
                        label: const Text('Retour'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(confettiController: _c, blastDirectionality: BlastDirectionality.explosive),
          ),
        ],
      ),
    );
  }
}

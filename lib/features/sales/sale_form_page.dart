import 'package:flutter/material.dart';
import '../../core/constants.dart';
import '../../widgets/merchant_header.dart';
import '../../data/repositories/sale_repository.dart';
import '../../data/services/auth_service.dart';
import '../auth/login_page.dart';
import '../payment/qr_payment_page.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/section_card.dart';
import '../../widgets/amount_formatter.dart';
import 'dashboard_summary.dart'; // ✅ Dashboard

class SaleFormPage extends StatefulWidget {
  const SaleFormPage({super.key});
  @override
  State<SaleFormPage> createState() => _SaleFormPageState();
}

class _SaleFormPageState extends State<SaleFormPage> {
  final _amountCtrl = TextEditingController();
  final _customerCtrl = TextEditingController();
  final repo = SaleRepository();
  final merchantId = K.merchantId;
  bool _busy = false;

  Future<void> _showHistory() async {
    final all = await repo.listSales();
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        child: ListView.separated(
          itemCount: all.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final e = all[i];
            return ListTile(
              leading: const Icon(Icons.history),
              title: Text('${e['amount']} GNF — ${e['status']}'),
              subtitle: Text('${e['created_at']}'),
              dense: true,
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouvelle vente'),
        actions: [
          IconButton(
            tooltip: 'Rafraîchir',
            icon: const Icon(Icons.refresh),
            onPressed: () => setState(() {}), // ✅ refresh du dashboard
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Déconnexion',
            onPressed: () async {
              await AuthService.signOut();
              if (!mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
              );
            },
          ),
        ],
      ),

      // ✅ Pull-to-refresh pour recharger le dashboard
      body: RefreshIndicator(
        onRefresh: () async => setState(() {}),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
          children: [
            const MerchantHeader(),
            const SizedBox(height: 8),

            // ✅ DASHBOARD
            DashboardSummary(repo: repo),
            const SizedBox(height: 8),

            SectionCard(
              title: 'Détails du client',
              trailing: IconButton(
                icon: const Icon(Icons.history),
                onPressed: _showHistory,
                tooltip: 'Historique',
              ),
              child: TextField(
                controller: _customerCtrl,
                decoration: const InputDecoration(
                  labelText: 'Client (optionnel)',
                  prefixIcon: Icon(Icons.person_outline),
                ),
              ),
            ),

            SectionCard(
              title: 'Montant',
              child: TextField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [AmountThousandsFormatter()], // ✅ séparateur milliers
                decoration: const InputDecoration(
                  labelText: 'Montant (GNF)',
                  prefixIcon: Icon(Icons.attach_money),
                  suffixText: 'GNF',
                ),
              ),
            ),

            const SizedBox(height: 8),
            PrimaryButton(
              label: 'Générer QR / Paiement',
              icon: Icons.qr_code_2_rounded,
              busy: _busy,
              onPressed: () async {
                final amt = AmountThousandsFormatter.parseToInt(_amountCtrl.text);
                if (amt <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Entre un montant valide')),
                  );
                  return;
                }
                setState(() => _busy = true);
                final saleId = await repo.createSale(
                  merchantId: merchantId,
                  amount: amt,
                  customer: _customerCtrl.text.trim().isEmpty
                      ? null
                      : _customerCtrl.text.trim(),
                );
                if (!mounted) return;
                setState(() => _busy = false);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QrPaymentPage(saleId: saleId, amount: amt),
                  ),
                );
              },
            ),

            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _showHistory,
              icon: const Icon(Icons.list_alt),
              label: const Text('Voir historique'),
            ),

            const SizedBox(height: 6),
            Text(
              'Astuce : glisse vers le bas pour rafraîchir les statistiques du jour.',
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../data/repositories/sale_repository.dart';
import '../../data/services/sync_service.dart';

class ReconciliationPage extends StatefulWidget {
  const ReconciliationPage({super.key});

  @override
  State<ReconciliationPage> createState() => _ReconciliationPageState();
}

class _ReconciliationPageState extends State<ReconciliationPage> {
  int _pending = 0;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _count();
  }

  Future<void> _count() async {
    final repo = SaleRepository();
    final p = await repo.pendingToSync();
    setState(() => _pending = p.length);
  }

  Future<void> _syncNow() async {
    setState(() => _loading = true);
    try {
      await SyncService.manualSync();
      await _count();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(' Synchronisation terminée avec succès'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('️ Erreur lors de la synchronisation : $e'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rapprochement de caisse')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Transactions en attente de synchro : $_pending',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _loading ? null : _syncNow,
              icon: _loading
                  ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
              )
                  : const Icon(Icons.cloud_sync),
              label: Text(_loading ? 'Synchronisation...' : 'Synchroniser maintenant'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ce bouton envoie toutes les ventes locales non synchronisées vers le serveur. '
                  'Assure-toi d’avoir une connexion Internet active.',
              style: TextStyle(fontSize: 13, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

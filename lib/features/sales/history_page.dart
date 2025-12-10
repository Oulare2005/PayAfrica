import 'package:flutter/material.dart';
import '../../core/di.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  List<Map<String, dynamic>> _rows = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final all = await DI.sales.listSales();
    setState(() => _rows = all);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Historique')),
      body: ListView.separated(
        itemCount: _rows.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (_, i) {
          final e = _rows[i];
          return ListTile(
            title: Text('${e['amount']} GNF — ${e['status']}'),
            subtitle: Text(e['created_at']),
            trailing: e['synced'] == 1 ? const Icon(Icons.cloud_done) : const Icon(Icons.cloud_off),
          );
        },
      ),
    );
  }
}

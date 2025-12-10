import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/repositories/sale_repository.dart';

class DashboardSummary extends StatefulWidget {
  final SaleRepository repo;
  const DashboardSummary({super.key, required this.repo});

  @override
  State<DashboardSummary> createState() => _DashboardSummaryState();
}

class _DashboardSummaryState extends State<DashboardSummary> {
  late Future<_Stats> _future;
  final _fmtInt = NumberFormat.decimalPattern();
  final _fmtMoney = NumberFormat.decimalPattern();

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_Stats> _load() async {
    try {
      // ⚠️ Timeout 2s pour éviter de bloquer l’UI si un plugin traîne (ex. Windows)
      final all = await widget.repo.listSales().timeout(const Duration(seconds: 2), onTimeout: () {
        debugPrint('Dashboard: timeout listSales -> return empty');
        return <Map<String, dynamic>>[];
      });

      final now = DateTime.now();
      int count = 0, total = 0;

      for (final e in all) {
        final created = e['created_at']?.toString();
        final amount = (e['amount'] as num?)?.toInt() ?? 0;
        if (created == null) continue;
        DateTime? dt;
        try {
          dt = DateTime.parse(created).toLocal();
        } catch (_) {
          // si pas ISO, essaie format simple yyyy-MM-dd HH:mm:ss
          try {
            dt = DateTime.tryParse(created.replaceFirst(' ', 'T'));
          } catch (_) {}
        }
        if (dt == null) continue;
        final isToday = dt.year == now.year && dt.month == now.month && dt.day == now.day;
        if (isToday) { count++; total += amount; }
      }
      return _Stats(count: count, total: total, average: count == 0 ? 0 : total ~/ count);
    } catch (e) {
      debugPrint('Dashboard error: $e');
      return _Stats(count: 0, total: 0, average: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_Stats>(
      future: _future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          // Skeleton visible pendant le chargement
          return Row(
            children: const [
              Expanded(child: _TileSkeleton()), SizedBox(width: 8),
              Expanded(child: _TileSkeleton()), SizedBox(width: 8),
              Expanded(child: _TileSkeleton()),
            ],
          );
        }
        final s = snap.data ?? _Stats(count: 0, total: 0, average: 0);
        return Row(
          children: [
            Expanded(child: _Tile(title: 'Total du jour', value: '${_fmtMoney.format(s.total)} GNF', icon: Icons.payments)),
            const SizedBox(width: 8),
            Expanded(child: _Tile(title: 'Ventes', value: _fmtInt.format(s.count), icon: Icons.receipt_long)),
            const SizedBox(width: 8),
            Expanded(child: _Tile(title: 'Ticket moyen', value: '${_fmtMoney.format(s.average)} GNF', icon: Icons.equalizer)),
          ],
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  const _Tile({required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: scheme.primary.withOpacity(.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: scheme.primary),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: scheme.onSurfaceVariant, fontSize: 12)),
                  const SizedBox(height: 4),
                  Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TileSkeleton extends StatelessWidget {
  const _TileSkeleton();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: SizedBox(
        height: 64,
        child: Row(
          children: [
            const SizedBox(width: 14),
            Container(width: 36, height: 36, decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(10))),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 10, width: 90, color: Colors.black12),
                  const SizedBox(height: 6),
                  Container(height: 12, width: 120, color: Colors.black12),
                ],
              ),
            ),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }
}

class _Stats {
  final int count;
  final int total;
  final int average;
  _Stats({required this.count, required this.total, required this.average});
}

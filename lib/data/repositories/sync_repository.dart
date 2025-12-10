import '../services/api_client.dart';
import 'sale_repository.dart';

class SyncRepository {
  final ApiClient api;
  final SaleRepository sales;
  SyncRepository({required this.api, required this.sales});

  Future<int> pushPending() async {
    final pending = await sales.pendingToSync();
    if (pending.isEmpty) return 0;
    final res = await api.syncSales(pending);
    final paidIds = (res.data['paid'] as List).cast<String>();
    for (final id in paidIds) {
      await sales.markSynced(id, paid: true);
    }
    return paidIds.length;
  }
}

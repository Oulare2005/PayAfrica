import '../../core/di.dart';
import '../../core/logger.dart';

class SyncService {
  static Future<void> manualSync() async {
    try {
      final count = await DI.sync.pushPending();
      logi('Synchro OK: $count ventes marquées payées');
    } catch (e) {
      logi('Synchro ERREUR: $e');
      rethrow;
    }
  }
}

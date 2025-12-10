// "DI" minimaliste — ici on expose juste les singletons principaux.
import '../data/services/api_client.dart';
import '../data/repositories/sale_repository.dart';
import '../data/repositories/sync_repository.dart';
import 'env.dart';

class DI {
  static final api = ApiClient(Env.apiBaseUrl);
  static final sales = SaleRepository();
  static final sync = SyncRepository(api: api, sales: sales);
}

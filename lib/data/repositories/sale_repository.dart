import 'package:uuid/uuid.dart';
import 'package:sqflite/sqflite.dart';
import '../db/app_database.dart';

class SaleRepository {
  final _uuid = const Uuid();

  Future<String> createSale({
    required String merchantId,
    required int amount,
    String? customer,
  }) async {
    final db = await AppDatabase().database;
    final id = _uuid.v4();
    await db.insert('sales', {
      'id': id,
      'merchant_id': merchantId,
      'amount': amount,
      'customer': customer,
      'status': 'pending',
      'created_at': DateTime.now().toIso8601String(),
      'synced': 0,
    });
    return id;
  }

  Future<List<Map<String, dynamic>>> listSales() async {
    final db = await AppDatabase().database;
    return db.query('sales', orderBy: 'created_at DESC');
  }

  Future<List<Map<String, dynamic>>> pendingToSync() async {
    final db = await AppDatabase().database;
    return db.query('sales', where: 'synced = ?', whereArgs: [0]);
  }

  Future<void> markSynced(String id, {bool paid = true}) async {
    final db = await AppDatabase().database;
    await db.update(
      'sales',
      {'synced': 1, 'status': paid ? 'paid' : 'failed'},
      where: 'id = ?', whereArgs: [id],
    );
  }
}

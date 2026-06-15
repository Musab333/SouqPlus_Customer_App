import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SQLiteDatabase {
  // ─── Singleton ────────────────────────────────────────────────
  static Database? _databaseInstance;

  Future<Database?> get database async {
    if (_databaseInstance == null) {
      _databaseInstance = await _initialDB();
    }
    return _databaseInstance;
  }

  // ─── Initialize ───────────────────────────────────────────────
  Future<Database> _initialDB() async {
    final String databasePath = await getDatabasesPath();
    final String path = join(databasePath, 'mabieat_app.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      // Enable foreign key support for CASCADE deletes
      onOpen: (db) async => await db.execute('PRAGMA foreign_keys = ON'),
    );
  }

  // ─── Create Tables ────────────────────────────────────────────
  Future<void> _onCreate(Database db, int version) async {
    // Sales table: stores payment info and date
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sales (
        id               INTEGER PRIMARY KEY AUTOINCREMENT,
        payment_method   TEXT    NOT NULL,
        cash_amount      REAL,
        transaction_number TEXT,
        sale_date        TEXT    NOT NULL,
        created_at       TEXT    NOT NULL
      )
    ''');

    // Sale products table: stores individual items per sale
    await db.execute('''
      CREATE TABLE IF NOT EXISTS sale_products (
        id           INTEGER PRIMARY KEY AUTOINCREMENT,
        sale_id      INTEGER NOT NULL,
        product_name TEXT    NOT NULL,
        quantity     REAL    NOT NULL,
        price        REAL    NOT NULL,
        notes        TEXT,
        FOREIGN KEY (sale_id) REFERENCES sales(id) ON DELETE CASCADE
      )
    ''');

    print('✅ Database created: sales and sale_products tables ready.');
  }

  // ─── Sales CRUD ───────────────────────────────────────────────

  /// Insert a new sale and return its generated ID
  Future<int> insertSale(Map<String, dynamic> saleData) async {
    final Database? db = await database;
    return await db!.insert('sales', saleData);
  }

  /// Insert a product linked to a sale
  Future<int> insertProduct(Map<String, dynamic> productData) async {
    final Database? db = await database;
    return await db!.insert('sale_products', productData);
  }

  /// Get all sales ordered by date descending
  Future<List<Map<String, dynamic>>> getAllSales() async {
    final Database? db = await database;
    return await db!.query('sales', orderBy: 'sale_date DESC, id DESC');
  }

  /// Get all products belonging to a specific sale
  Future<List<Map<String, dynamic>>> getProductsBySaleId(int saleId) async {
    final Database? db = await database;
    return await db!.query(
      'sale_products',
      where: 'sale_id = ?',
      whereArgs: [saleId],
    );
  }

  /// Get all sales for a given date string (format: yyyy-MM-dd)
  Future<List<Map<String, dynamic>>> getSalesByDate(String date) async {
    final Database? db = await database;
    return await db!.query(
      'sales',
      where: 'sale_date = ?',
      whereArgs: [date],
      orderBy: 'id DESC',
    );
  }

  /// Get all sales for a payment method (`cash` or `electronic`)
  Future<List<Map<String, dynamic>>> getSalesByPaymentMethod(
    String paymentMethod,
  ) async {
    final Database? db = await database;
    return await db!.query(
      'sales',
      where: 'payment_method = ?',
      whereArgs: [paymentMethod],
      orderBy: 'sale_date DESC, id DESC',
    );
  }

  /// Delete a sale; cascade removes its products automatically
  Future<int> deleteSale(int id) async {
    final Database? db = await database;
    return await db!.delete('sales', where: 'id = ?', whereArgs: [id]);
  }

  /// Update a sale record by id
  Future<int> updateSale(int id, Map<String, dynamic> data) async {
    final Database? db = await database;
    return await db!.update('sales', data, where: 'id = ?', whereArgs: [id]);
  }

  // ─── Generic helpers (kept from original) ────────────────────

  Future<List<Map>> readData(String sql) async {
    final Database? mydb = await database;
    return await mydb!.rawQuery(sql);
  }

  Future<int> insertData(String sql) async {
    final Database? mydb = await database;
    return await mydb!.rawInsert(sql);
  }

  Future<int> updateData(String sql) async {
    final Database? mydb = await database;
    return await mydb!.rawUpdate(sql);
  }

  Future<int> deleteData(String sql) async {
    final Database? mydb = await database;
    return await mydb!.rawDelete(sql);
  }

  Future<List<Map>> read(String tableName) async {
    final Database? mydb = await database;
    return await mydb!.query(tableName);
  }

  Future<int> insert(String tableName, Map<String, dynamic> data) async {
    final Database? mydb = await database;
    return await mydb!.insert(tableName, data);
  }

  Future<int> update(
    String tableName,
    Map<String, dynamic> data,
    String? where,
  ) async {
    final Database? mydb = await database;
    return await mydb!.update(tableName, data, where: where);
  }

  Future<int> delete(String tableName, String? where) async {
    final Database? mydb = await database;
    return await mydb!.delete(tableName, where: where);
  }

  // ─── Upgrade ──────────────────────────────────────────────────
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Drop old placeholder tables from template
      await db.execute('DROP TABLE IF EXISTS tableName1');
      await db.execute('DROP TABLE IF EXISTS tableName2');
      await db.execute('DROP TABLE IF EXISTS tableName3');

      // Create real application tables
      await db.execute('''
        CREATE TABLE IF NOT EXISTS sales (
          id               INTEGER PRIMARY KEY AUTOINCREMENT,
          payment_method   TEXT    NOT NULL,
          cash_amount      REAL,
          transaction_number TEXT,
          sale_date        TEXT    NOT NULL,
          created_at       TEXT    NOT NULL
        )
      ''');

      await db.execute('''
        CREATE TABLE IF NOT EXISTS sale_products (
          id           INTEGER PRIMARY KEY AUTOINCREMENT,
          sale_id      INTEGER NOT NULL,
          product_name TEXT    NOT NULL,
          quantity     REAL    NOT NULL,
          price        REAL    NOT NULL,
          notes        TEXT,
          FOREIGN KEY (sale_id) REFERENCES sales(id) ON DELETE CASCADE
        )
      ''');
    }
    print('🔄 Database upgraded: v$oldVersion → v$newVersion');
  }
}

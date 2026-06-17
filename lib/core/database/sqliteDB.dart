import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SQLiteDatabase {
  // Singleton instance
  static Database? _databaseInstance;

  Future<Database?> get database async {
    // If the database already exists, return it; otherwise, initialize it
    if (_databaseInstance == null) {
      return _databaseInstance = await initialDB();
    }
    // Return the existing database instance
    return _databaseInstance;
  }

  // Initialize the database
  initialDB() async {
    // Get the default database path and create the full path for our database
    String databasepath = await getDatabasesPath();
    // Join the database path with the database name to create the full path
    String path = join(databasepath, "DatabaseName.db");
    Database database = await openDatabase(
      path,
      onCreate: _onCreate,
      version: 1,
      onUpgrade: _onUpgrade,
    );
    return database;
  }

  // This method is called when the database is created for the first time
  _onCreate(Database db, int version) async {
    // Create the table 1
    await db.execute('''
      CREATE TABLE tableName1 (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        content TEXT NOT NULL,
        isUserMessage INTEGER NOT NULL,
        timestamp TEXT NOT NULL
      )
    ''');
    // Create the table 2 if needed
    await db.execute('''
      CREATE TABLE tableName2 (
        "id" INTEGER PRIMARY KEY AUTOINCREMENT,
        "content" TEXT NOT NULL,
        "isUserMessage" INTEGER NOT NULL,
        "timestamp" TEXT NOT NULL
      )
    ''');
    // Use the execute method to create another table if needed
    // Alternatively, you can use a batch to execute multiple SQL statements together
    Batch batch = db.batch();
    batch.execute('''
        CREATE TABLE tableName3 (
          "id" INTEGER PRIMARY KEY AUTOINCREMENT,
          "content" TEXT NOT NULL,
          "isUserMessage" INTEGER NOT NULL,
          "timestamp" TEXT NOT NULL
        )
      ''');
    await batch.commit();

    print("Database and messages table created successfully");
  }

  // Select data from the database using a raw SQL query
  readData(String sql) async {
    Database? mydb = await database;
    List<Map> response = await mydb!.rawQuery(sql);
    return response;
  }

  // Insert data into the database using a raw SQL query
  insertData(String sql) async {
    Database? mydb = await database;
    int response = await mydb!.rawInsert(sql);
    return response;
  }

  // Update data in the database using a raw SQL query
  updateData(String sql) async {
    Database? mydb = await database;
    int response = await mydb!.rawUpdate(sql);
    return response;
  }

  // Delete data from the database using a raw SQL query
  deleteData(String sql) async {
    Database? mydb = await database;
    int response = await mydb!.rawDelete(sql);
    return response;
  }

  // Alternatively, you can use the built-in methods for CRUD operations instead of raw SQL queries
  // Select data from the database using the query method
  read(String tableName) async {
    Database? mydb = await database;
    List<Map> response = await mydb!.query(tableName);
    return response;
  }

  // Insert data into the database using the insert method
  insert(String tableName, Map<String, dynamic> data) async {
    Database? mydb = await database;
    int response = await mydb!.insert(tableName, data);
    return response;
  }

  // Update data in the database using the update method
  update(String tableName, Map<String, dynamic> data, String? where) async {
    Database? mydb = await database;
    int response = await mydb!.update(tableName, data, where: where);
    return response;
  }

  // Delete data from the database using the delete method
  delete(String tableName, String? where) async {
    Database? mydb = await database;
    int response = await mydb!.delete(tableName, where: where);
    return response;
  }
  // You can also add methods for more complex queries, transactions, or batch operations as needed

  // This method is called when the database needs to be upgraded
  _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle database upgrades if needed
    if (oldVersion < newVersion) {
      // For example, you can add new tables or columns here
      // await db.execute('ALTER TABLE messages ADD COLUMN new_column TEXT');
    }
    // Execute can changes based on version numbers
    //await db.execute("ALTER TABLE tableName1 ADD COLUMN new_column TEXT");
    print("Database upgraded from version $oldVersion to $newVersion");
  }
}

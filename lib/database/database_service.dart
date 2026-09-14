import 'package:app_crud/models/product.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  Future<Database> initDatabase() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath , 'app.db');

    return await openDatabase(
      path,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE products (
          id INTEGER PRIMARY KEY,
          name TEXT NOT NULL,
          price REAL NOT NULL)
        ''');
      },
      version: 1,
    );
  }

  Future<int> insertProduct() async {
    final db = await initDatabase();

    final id = await db.insert('products', {'name': 'Clavier', 'price': 25000});

    return id;
  }

  Future<List<Product>> getProducts() async {
    final db = await initDatabase();

    final products = await db.query('products');

    return products.map((i)=> Product.fromMap(i)).toList();
  }

  Future<int> updateProduct(int id, String name, double price) async {
    final db = await initDatabase();

    final result = await db.update(
      'products',
      {'name': name, 'price': price},
      where: 'id = ?',
      whereArgs: [id],
    );

    return result;
  }

  Future<int> deleteProduct(int id) async {
    final db = await initDatabase();

    final deleteResult = await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );

    return deleteResult;
  }
}

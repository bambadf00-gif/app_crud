import 'package:app_crud/database/database_service.dart';
import 'package:app_crud/models/product.dart';

class ProductRepository {
  final DatabaseService databaseService;

  ProductRepository(this.databaseService);

  Future<List<Product>> getProducts(){
    return databaseService.getProducts();
  }

  Future<int> insertProduct() async {
    return await databaseService.insertProduct();
  }

  Future<int> updateProduct(Product prod) async {
    return await databaseService.updateProduct(prod.id, prod.name, prod.price);
  }

  Future<int> deleteProduct(int id) async {
    return await databaseService.deleteProduct(id);
  }
}

// final productRepository = Provider<Product>((ref)=>{

// });
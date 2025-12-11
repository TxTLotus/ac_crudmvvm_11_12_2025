import 'package:flutter/foundation.dart';
import '../models/model.producto.dart';
import '../services/service.product.dart';

class ProductViewModel extends ChangeNotifier {
  final ProductService _service = ProductService();
  List<Product> products = [];
  bool isLoading = false;

  Future<void> fetchProducts() async {
    isLoading = true;
    notifyListeners();

    try {
      products = await _service.getProducts();
    } catch (e) {
      print("Error: $e");
    }

    isLoading = false;
    notifyListeners();
  }

  Future<void> addProduct(Product product) async {
    try {
      final newProduct = await _service.addProduct(product);
      products.add(newProduct);
      notifyListeners();
    } catch (e) {
      print("Error al agregar producto: $e");
    }
  }

  Future<void> updateProduct(Product product) async {
    try {
      final updated = await _service.updateProduct(product);
      int index = products.indexWhere((p) => p.id == updated.id);
      if (index != -1) products[index] = updated;
      notifyListeners();
    } catch (e) {
      print("Error al actualizar producto: $e");
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await _service.deleteProduct(id);
      products.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      print("Error al eliminar producto: $e");
    }
  }
}

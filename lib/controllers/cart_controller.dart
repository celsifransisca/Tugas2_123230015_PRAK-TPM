import 'package:belajar_getx/models/product.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final _products = <Product>[].obs;

  void addProduct(Product product) {
    _products.add(product);
  }

  void removeProduct(Product product) {
    _products.remove(product);
  }

  List<Product> get products => _products;

  double get totalPrice => _products.fold(0, (sum, item) => sum + item.price);

  int get count => _products.length;
}

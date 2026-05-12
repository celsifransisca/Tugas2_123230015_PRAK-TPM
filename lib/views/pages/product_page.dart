import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../views/widgets/product_card.dart';
import 'cart_page.dart';

class ProductPage extends GetView<ProductController> {
  const ProductPage({super.key});

  // // tidak boleh harusnya
  // final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    // Menginisialisasi CartController agar bisa digunakan pada Badge dan Button
    final cartController = Get.put(CartController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Home Page'),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Get.toNamed('/cart'),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Obx(() {
                  // Badge otomatis terupdate sesuai jumlah item
                  if (cartController.count == 0) return const SizedBox.shrink();
                  return Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${cartController.count}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Obx(() {
          if (controller.isLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Colors.blueGrey),
            );
          }
          return GridView.builder(
            itemCount: controller.products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final product = controller.products[index];
              return ProductCard(
                product: product,
                onTap: () {
                  Get.toNamed("/detail", arguments: product);
                },
                onAddCart: () {
                  cartController.addProduct(product);
                  Get.snackbar(
                    'Sukses',
                    'Produk ditambahkan ke keranjang',
                    duration: const Duration(seconds: 1),
                  );
                },
              );
            },
          );
        }),
      ),
    );
  }
}

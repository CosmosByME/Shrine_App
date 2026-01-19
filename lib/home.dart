import 'package:flutter/material.dart';
import 'package:myapp/model/product.dart';
import 'package:myapp/model/products_repository.dart';
import 'package:myapp/supplemental/asymmetric_view.dart';

class HomePage extends StatelessWidget {
  final Category category;
  const HomePage({super.key, this.category = Category.all});

  @override
  Widget build(BuildContext context) {
    return AsymmetricView(
      products: ProductsRepository.loadProducts(category),
    );
  }
}

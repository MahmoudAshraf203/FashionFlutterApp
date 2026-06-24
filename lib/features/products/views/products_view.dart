import 'package:fashionslider/core/widgets/product_filter.dart';
import 'package:fashionslider/core/widgets/custom_appbar.dart';
import 'package:fashionslider/features/productDetails/views/product_details_view.dart';
import 'package:fashionslider/features/products/data/product_model.dart';
import 'package:fashionslider/features/products/widgets/product_item.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  List<ProductModel> products = [
    ProductModel(
      image: 'assets/products/men1.png',
      title: 'Gray coat and white T-sh',
      price: 30,
    ),
    ProductModel(
      image: 'assets/products/men2.png',
      title: 'Top man black',
      price: 20,
    ),
    ProductModel(
      image: 'assets/products/men3.png',
      title: 'Deep gray essential regul',
      price: 25,
    ),
    ProductModel(
      image: 'assets/products/men4.png',
      title: 'Top man black with Trous',
      price: 40,
    ),
    ProductModel(
      image: 'assets/products/men1.png',
      title: 'Gray coat and white T-sh',
      price: 30,
    ),
    ProductModel(
      image: 'assets/products/men3.png',
      title: 'Deep gray essential regul',
      price: 25,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        prefix: 'assets/icons/arrow-left.svg',
        title: 'Men',
        suffix: 'assets/icons/basket.svg',
        onTap: () => Navigator.pop(context),
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ProductFilter(),
          ),
          const Gap(8),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 3,
                  childAspectRatio: 1 / 1.78,
                ),
                itemBuilder: (context, index) {
                  return ProductItem(product: products[index], onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailsView(product:  products[index]))),);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

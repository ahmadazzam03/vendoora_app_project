import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:test_app/model/product_models.dart';
import 'package:test_app/view/widgets/productDetails/add_cart.dart';
import 'package:test_app/view/widgets/productDetails/clothes_info.dart';
import 'package:test_app/view/widgets/productDetails/image_slider.dart';
import 'package:test_app/view/widgets/productDetails/size_list.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key, required this.productModels});

  final ProductModels productModels;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            ImageSlider(imageUrl: [productModels.image]),
            ClothesInfo(
              title: productModels.title,
              productId: productModels.id,
              rate: productModels.rating.rate,
              description: productModels.description,
            ),

            SizeList(),
            AddCart(price: productModels.price, productModels: productModels),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:readmore/readmore.dart';
import 'package:test_app/logic/controller/product_controller.dart';
import 'package:test_app/utils/theme.dart';
import 'package:test_app/view/widgets/text_utils.dart';

class ClothesInfo extends StatelessWidget {
  ClothesInfo({
    super.key,
    required this.title,
    required this.productId,
    required this.rate,
    required this.description,
  });

  final String title;

  final controller = Get.find<ProductController>();
  final int productId;
  final double rate;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  title,
                  style: TextStyle(
                    color: Get.isDarkMode ? Colors.white : Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 20),

              Obx(
                () => Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey.withOpacity(0.4),
                  ),
                  child: IconButton(
                    onPressed: () {
                      controller.managFavorites(productId);
                    },
                    icon: controller.isFavorites(productId)
                        ? const Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: 20,
                          )
                        : const Icon(
                            Icons.favorite_outline,
                            color: Colors.black,
                            size: 20,
                          ),
                  ),
                ),
              ),
            ],
          ),

          Row(
            children: [
              TextUtils(
                text: '$rate',
                color: Get.isDarkMode ? Colors.white : Colors.black,
                fontSize: 16,
                fontWeight: FontWeight.w700,
                decoration: TextDecoration.none,
              ),

              const SizedBox(width: 10),

              RatingBarIndicator(
                rating: rate,
                itemBuilder: (context, index) =>
                    const Icon(Icons.star, color: Colors.amber),
                itemCount: 5,
                itemSize: 25,
                direction: Axis.horizontal,
              ),
            ],
          ),

          const SizedBox(height: 10),

          ReadMoreText(
            description,
            trimLines: 2,
            textAlign: TextAlign.justify,
            trimMode: TrimMode.Line,
            trimExpandedText: 'show less',
            trimCollapsedText: 'read more',
            lessStyle: TextStyle(
              fontSize: 18,
              color: Get.isDarkMode ? pinkClr : mainColor,
              fontWeight: FontWeight.bold,
            ),
            moreStyle: TextStyle(
              fontSize: 18,
              color: Get.isDarkMode ? pinkClr : mainColor,
              fontWeight: FontWeight.bold,
            ),
            style: TextStyle(
              fontSize: 16,
              color: Get.isDarkMode ? Colors.white : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

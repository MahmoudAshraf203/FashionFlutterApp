import 'package:fashionslider/features/products/data/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({super.key, required this.product, this.onTap});

  final ProductModel product;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 200,
            height: 255,
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
            color: Color(0xffECECEC),
      borderRadius: BorderRadius.circular(6)
            ),
            child: Stack(
              children: [
                Center(
                  child: Image.asset(product.image, width: 134),
                ),
                Positioned(
                  left: 8,
                  right: 12,
                  bottom: 0,
                  child: SvgPicture.asset('assets/shado.svg', width: 134),
                ),
              ],
            ),
          ),
          const Gap(3),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
          product.title,
              style: GoogleFonts.inter(
                textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Gap(3),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '£${product.price}',
                  style: GoogleFonts.inter(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SvgPicture.asset('assets/icons/heart.svg', width: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

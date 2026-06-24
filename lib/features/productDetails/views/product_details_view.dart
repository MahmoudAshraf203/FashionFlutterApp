import 'package:fashionslider/core/widgets/custom_appbar.dart';
import 'package:fashionslider/core/widgets/product_filter.dart';
import 'package:fashionslider/features/products/data/product_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key, required this.product});
  final ProductModel product;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        barrierColor: Colors.transparent,
        builder: (context) {
          return DraggableScrollableSheet(
            initialChildSize: 0.15,
            minChildSize: 0.1,
            maxChildSize: 0.9,

            expand: false,
            builder: (context, scrollController) {
              return Container(
                color: Colors.white,
                padding: EdgeInsets.all(15),
                child: ListView(
                  controller: scrollController,
                  children: [
                    Center(
                      child: Container(
                        width: 42,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Color(0xffD9D9D9),
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                    ),

                    const Gap(15),
                    Text(
                      widget.product.title,
                      style: GoogleFonts.inter(
                        textStyle: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const Gap(20),
                    Row(
                      children: [
                        Text(
                          '£${widget.product.price}',
                          style: GoogleFonts.inter(
                            textStyle: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Spacer(),
                        SvgPicture.asset('assets/icons/heart.svg', width: 18),
                        const Gap(10),
                        Text(
                          '450',
                          style: GoogleFonts.inter(
                            textStyle: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),

                    const Gap(30),

                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        border: BoxBorder.all(
                          color: Color(0xffD9D9D9),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          Text(
                            'Select color',
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Gap(10),
                          SvgPicture.asset(
                            'assets/icons/select.svg',
                            width: 12,
                          ),

                          Spacer(),
                          Container(
                            height: 31,
                            width: 1,
                            decoration: BoxDecoration(
                              color: Color(0xffD9D9D9),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          Spacer(),
                          Text(
                            'Select size',
                            style: GoogleFonts.inter(
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Gap(10),
                          SvgPicture.asset(
                            'assets/icons/select.svg',
                            width: 12,
                          ),
                        ],
                      ),
                    ),

                    const Gap(20),

                    Container(
                      width: 390,
                      height: 55,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Add To Bag',
                        style: GoogleFonts.inter(
                          textStyle: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        prefix: 'assets/icons/arrow-left.svg',
        title: 'Men',
        suffix: 'assets/icons/basket.svg',
        onTap: () => Navigator.pop(context),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ProductFilter(),
            ),

            const Gap(10),

            SizedBox(
              width: 260,
              child: Stack(
                children: [
                  Center(
                    child: Image.asset(
                      widget.product.image,
                      height: 600,
                      fit: BoxFit.fitHeight,
                    ),
                  ),
                  Positioned(
                    left: 8,
                    right: 12,
                    bottom: 0,
                    child: SvgPicture.asset('assets/shado.svg', width: 297),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

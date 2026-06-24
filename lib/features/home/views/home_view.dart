import 'package:fashionslider/core/widgets/custom_appbar.dart';
import 'package:fashionslider/features/home/data/category_model.dart';
import 'package:fashionslider/features/home/widgets/category_item.dart';
import 'package:fashionslider/features/products/views/products_view.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:video_player/video_player.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late VideoPlayerController _controller;

  final List<CategoryModel> categories = [
    CategoryModel(image: 'assets/categories/women.png', title: 'Women'),
    CategoryModel(image: 'assets/categories/deals.png', title: 'Deals'),
    CategoryModel(image: 'assets/categories/men.png', title: 'Men'),
    CategoryModel(image: 'assets/categories/kids.png', title: 'Kids'),
    CategoryModel(image: 'assets/categories/women.png', title: 'Women'),
    CategoryModel(image: 'assets/categories/deals.png', title: 'Deals'),
  ];

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.asset('assets/video/video.mp4')
      ..setLooping(true)
      ..initialize().then((_) {
        // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
        setState(() {
          _controller.play();
        });
      });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        prefix: 'assets/icons/menu.svg',
        title: 'Runway',
        suffix: 'assets/icons/notification.svg',
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            AspectRatio(aspectRatio: 0.74, child: VideoPlayer(_controller)),

            const Gap(15),

            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Text(
                'Gategories',
                style: GoogleFonts.inter(
                  textStyle: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const Gap(8),

            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(categories.length, (index) {
                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: CategoryItem(
                      image: categories[index].image,
                      title: categories[index].title,
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (c) => const ProductsView()),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

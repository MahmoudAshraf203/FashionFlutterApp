import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppbar({
    super.key,
    required this.prefix,
    required this.title,
    required this.suffix,
    this.onTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  final String prefix;
  final String title;
  final String suffix;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      toolbarHeight: preferredSize.height,
      leading: SizedBox.shrink(),
      leadingWidth: 0.0,
      scrolledUnderElevation: 0,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: onTap,
            child: SvgPicture.asset(prefix, width: 24),
          ),
          Text(
            title,
            style: GoogleFonts.inter(
              textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
          ),
          SvgPicture.asset(suffix, width: 24,),
        ],
      ),
    );
  }
}

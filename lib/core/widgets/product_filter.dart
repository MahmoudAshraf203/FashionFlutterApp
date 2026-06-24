import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductFilter extends StatelessWidget {
  const ProductFilter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Sort By',
          style: GoogleFonts.inter(
            textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        const Gap(8),
        SvgPicture.asset('assets/icons/select.svg', width: 12),
        Spacer(),
        SvgPicture.asset('assets/icons/filter.svg', width: 20),
        const Gap(5),
        Text(
          'Filter',
          style: GoogleFonts.inter(
            textStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        const Gap(15),
        SvgPicture.asset('assets/icons/box.svg', width: 20),
        const Gap(15),
        SvgPicture.asset('assets/icons/people.svg', width: 24),
      ],
    );
  }
}

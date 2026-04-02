import 'package:ecomm/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RatingWidget extends StatelessWidget {
  final double rating;
  final double size;
  const RatingWidget({super.key, required this.rating, this.size = 12});

  @override
  Widget build(BuildContext context) {
    final displayRating = rating.clamp(0, 5);

    return Row(
      children: List.generate(5, (index) {
        return Icon(
          Icons.star_rounded,
          size: size.sp,
          color: index < displayRating ? AppColors.warning : AppColors.border,
        );
      }),
    );
  }
}

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wqty/core/utils/app_colors_white_theme.dart';
import 'package:wqty/core/utils/app_strings.dart';
import 'package:wqty/core/utils/assets_manager.dart';
import 'package:wqty/core/utils/media_query_values.dart';
import 'package:wqty/features/home/domain/entities/category.dart';

class SubCategoryDesign extends StatelessWidget {
  final Category? subCategory;

  const SubCategoryDesign({required this.subCategory, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
          EdgeInsets.only(bottom: 5.h, top: 5.h, left: 1.5.w, right: 3.5.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          subCategory != null
              ? CachedNetworkImage(
                  imageUrl: subCategory!.image,
                  placeholder: (context, url) => CircularProgressIndicator(
                    color: KColors.blackColorMediumSize,
                  ),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                  fit:BoxFit.fitWidth,
              width:30.r,
                )
              : SvgPicture.asset(
            ImageAsset.subCategoryComingSoonImage,
                  color: KColors.blackColorMediumSize,
          width: 30.r,
          ),
          SizedBox(width: 10.w),
          Text(
            subCategory != null
                ? subCategory!.title
                : AppStrings.subCategoryComingSoonText,
            style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                  fontSize:
                      MediaQueryValues(context).width > 100 ? 20.sp : 18.sp,
                  color: KColors.blackColorMediumSize,
                ),
          ),
          const Spacer(),
          Icon(
            Icons.arrow_forward_ios_rounded,
            size: 14.r,
            color: KColors.blackColorMediumSize,
          ),
        ],
      ),
    );
  }
}

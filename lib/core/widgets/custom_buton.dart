import 'package:flutter/material.dart';

import 'package:movie_mentorship/core/theme/colors.dart';
import 'package:movie_mentorship/core/theme/styles.dart';

// ignore: must_be_immutable
class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
    this.bacgrouncColor,
    this.textColor,
    this.borderRadius,
    this.width,
    this.height,
    this.borderSideColor,
    required this.text,
    required this.onPressed,
  });
  final void Function()? onPressed;
  Color? bacgrouncColor;
  Color? textColor;
  Color? borderSideColor;
  final BorderRadius? borderRadius;
  final String text;
  final double? width, height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 32,
      width: width ?? MediaQuery.of(context).size.width,
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: bacgrouncColor ?? context.appColors.white,
          side: BorderSide(color: borderSideColor ?? context.appColors.grey),
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: AppStyles.textStyle12GreyW400(
            context,
          ).copyWith(color: textColor ?? context.appColors.grey),
        ),
      ),
    );
  }
}

import 'package:flutter/cupertino.dart'; 
import 'package:movie_mentorship/core/theme/colors.dart';

abstract class AppStyles {
  static TextStyle textStyle32(BuildContext context) =>
      TextStyle(fontSize: 32, fontWeight: FontWeight.bold);

  static TextStyle textStyle18Bold(BuildContext context) => TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: context.appColors.black,
  );

  static TextStyle textStyle20W600(BuildContext context) => TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: context.appColors.black,
  );

  static TextStyle textStyle14W600(BuildContext context) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: context.appColors.black,
  );
  static TextStyle textStyle15W400Grey(BuildContext context) => TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: context.appColors.grey,
  );

  static TextStyle textStyle16W600(BuildContext context) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: context.appColors.black,
  );
  static TextStyle textStyle16W600Grey(BuildContext context) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: context.appColors.grey,
  );
  static TextStyle textStyle16w400Grey(BuildContext context) => TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: context.appColors.grey,
  );

  static TextStyle textStyle24W600(BuildContext context) => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: context.appColors.black,
  );

  static TextStyle textStyle12GreyW400(BuildContext context) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: context.appColors.grey,
  );

  static TextStyle textStyle22Bold(BuildContext context) => TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: context.appColors.black,
  );
}

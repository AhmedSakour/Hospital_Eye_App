import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:hospital_app/core/themes/app_colors.dart';
import 'package:hospital_app/core/themes/app_styles.dart';

Future<dynamic> showRatingDailog(BuildContext context,
    {required Function(double) onRatingUpdate, Function()? submit}) {
  return showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
          actionsAlignment: MainAxisAlignment.start,
          actions: [
            IconButton(
                onPressed: submit,
                icon: Text(
                  'إرسال التقييم',
                  style:
                      AppStyles.regular18.copyWith(color: AppColors.blueColor),
                ))
          ],
          content: RatingBar.builder(
            initialRating: 0,
            direction: Axis.horizontal,
            allowHalfRating: true,
            itemCount: 5,
            itemPadding: const EdgeInsets.symmetric(horizontal: 4.0),
            itemBuilder: (context, _) => const Icon(
              Icons.star,
              color: Colors.amber,
            ),
            onRatingUpdate: onRatingUpdate,
          ));
    },
  );
}

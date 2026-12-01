import 'dart:io';

import 'package:contact_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

typedef OnPressedDelete = void Function();
typedef OnPressedEdit = void Function();

class InfoWidget extends StatelessWidget {
  final File? profileImage;
  final String userName;
  final String userEmail;
  final String userPhone;
  final OnPressedDelete onPressedDelete;
  final OnPressedEdit onPressedEdit;

  const InfoWidget({
    super.key,
    required this.profileImage,
    required this.userName,
    required this.userEmail,
    required this.userPhone,
    required this.onPressedDelete,
    required this.onPressedEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Container(
              height: 160.h,
              width: double.infinity,
              clipBehavior: Clip.antiAlias,
              decoration: BoxDecoration(
                color: AppColors.darkBlueColor,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
                border: Border.all(width: 1, color: AppColors.goldColor),
              ),
              child: profileImage != null
                  ? Image.file(profileImage!, fit: BoxFit.cover)
                  : Icon(Icons.person, size: 75.r, color: AppColors.goldColor),
            ),

            Container(
              margin: EdgeInsets.all(8.r),
              padding: EdgeInsets.all(8.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: AppColors.goldColor,
              ),
              child: Text(
                userName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: AppColors.darkBlueColor,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),

        Container(
          padding: EdgeInsets.only(
            left: 8.w,
            right: 8.w,
            top: 8.h,
            bottom: 8.h,
          ),
          decoration: BoxDecoration(
            color: AppColors.goldColor,
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(16.r)),
          ),
          child: Column(
            spacing: 5.h,
            children: [
              Row(
                spacing: 5.w,
                children: [
                  Icon(Icons.email, color: AppColors.darkBlueColor, size: 18.r),
                  Expanded(
                    child: Text(
                      userEmail,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.darkBlueColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              Row(
                spacing: 5.w,
                children: [
                  Icon(
                    Icons.phone_in_talk,
                    color: AppColors.darkBlueColor,
                    size: 18.r,
                  ),
                  Expanded(
                    child: Text(
                      userPhone,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: AppColors.darkBlueColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              Row(
                spacing: 6.w,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.darkBlueColor,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: onPressedEdit,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4.w,
                        children: [
                          Icon(
                            Icons.edit,
                            color: AppColors.whiteColor,
                            size: 16.r,
                          ),
                          Text(
                            'Edit',
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.redColor,
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                      ),
                      onPressed: onPressedDelete,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 4.w,
                        children: [
                          Icon(
                            Icons.delete,
                            color: AppColors.whiteColor,
                            size: 16.r,
                          ),
                          Text(
                            'Delete',
                            style: TextStyle(
                              color: AppColors.whiteColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
